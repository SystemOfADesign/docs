# Pushing OpenAI Codex CLI to a private npm mirror

Recipe for hand-publishing `@openai/codex` into a private npm registry (Artifactory npm-local shown; any registry that builds packuments from uploaded tarballs works) so air-gapped machines (no direct npm access) can `pnpm add -g @openai/codex`.

Last verified: 2026-12-16 against `@openai/codex@0.178.0` (published 2026-12-15).

## Why this is different from other CLIs

Most native-binary CLIs (claude-code, esbuild, biome) ship the platform binary as a **separate package** (`@scope/tool-darwin-arm64`). Codex does not.

Codex ships the platform binaries as **extra versions of the same package**, pulled in through npm alias optionalDependencies:

```json
"optionalDependencies": {
  "@openai/codex-darwin-arm64": "npm:@openai/codex@0.178.0-darwin-arm64",
  "@openai/codex-linux-x64":    "npm:@openai/codex@0.178.0-linux-x64",
  "@openai/codex-linux-arm64":  "npm:@openai/codex@0.178.0-linux-arm64",
  "@openai/codex-darwin-x64":   "npm:@openai/codex@0.178.0-darwin-x64",
  "@openai/codex-win32-x64":    "npm:@openai/codex@0.178.0-win32-x64",
  "@openai/codex-win32-arm64":  "npm:@openai/codex@0.178.0-win32-arm64"
}
```

Consequences for the mirror:

| | Separate-package CLIs | Codex |
|---|---|---|
| Packages to push | main + `tool-<platform>` | **one** package, N versions |
| Upload paths | `.../@scope/tool-darwin-arm64/-/tool-darwin-arm64-VER.tgz` | `.../@openai/codex/-/codex-VER.tgz` and `.../@openai/codex/-/codex-VER-darwin-arm64.tgz` |
| What the installer looks up | packument of each sibling package | **one** packument (`@openai/codex`) must list `VER` and `VER-<platform>` |
| Size | small | 140-160 MB per platform tarball, ~400 MB unpacked |

The main `@openai/codex@VER` tarball is a 13 KB stub: `bin/codex.js`, `package.json`, `README.md`. All the weight is in the platform versions.

## Package anatomy (0.178.0)

| Version | Tarball | Compressed | Unpacked | Contents |
|---|---|---|---|---|
| `0.178.0` | `codex-0.178.0.tgz` | 13 KB | 50 KB | stub + bin shim |
| `0.178.0-darwin-arm64` | `codex-0.178.0-darwin-arm64.tgz` | 144 MB | 380 MB | `vendor/aarch64-apple-darwin/...` |
| `0.178.0-linux-x64` | `codex-0.178.0-linux-x64.tgz` | 160 MB | 427 MB | `vendor/x86_64-unknown-linux-musl/...` |
| `0.178.0-linux-arm64` | `codex-0.178.0-linux-arm64.tgz` | similar | similar | `vendor/aarch64-unknown-linux-musl/...` |

Platform tarball layout (darwin-arm64 shown):

```
package/package.json                       name=@openai/codex, version=0.178.0-darwin-arm64, os=[darwin], cpu=[arm64]
package/vendor/aarch64-apple-darwin/bin/codex
package/vendor/aarch64-apple-darwin/bin/codex-code-mode-host
package/vendor/aarch64-apple-darwin/codex-path/rg
package/vendor/aarch64-apple-darwin/codex-resources/voice/...   gstreamer + opus dylibs, licenses
```

Target triples used by the shim: `aarch64-apple-darwin`, `x86_64-apple-darwin`, `x86_64-unknown-linux-musl`, `aarch64-unknown-linux-musl`, `x86_64-pc-windows-msvc`, `aarch64-pc-windows-msvc`. Linux builds are musl static, so they run on any glibc distro.

## How the shim resolves the binary

`bin/codex.js`:

1. Maps `process.platform`/`arch` to a target triple, then to the alias name (`@openai/codex-darwin-arm64`).
2. `require.resolve("@openai/codex-darwin-arm64/package.json")`, then `<that dir>/vendor/<triple>/bin/codex`.
3. **Fallback:** if the alias package is not resolvable, looks in `<main pkg>/vendor/<triple>/bin/codex`.
4. Throws `Missing optional dependency @openai/codex-darwin-arm64. Reinstall Codex` if neither exists.
5. `execve`s the native binary (Node is replaced, signals go straight through).

Step 3 is the escape hatch if alias resolution misbehaves on the mirror. See Traps.

## Prerequisites

- Artifactory **npm local** repo. Artifactory indexes npm tarballs on upload and rebuilds the packument + dist-tags itself. No manual reindex needed (unlike PyPI local repos).
- An Artifactory access token with deploy permission on that repo.
- A machine that can reach both `registry.npmjs.org` and the Artifactory host.
- Disk: ~1 GB free for a two-platform push.

Env used below:

```bash
export REG_URL="https://<registry-host>/artifactory"
export NPM_REPO="<npm-local-repo-key>"
export REG_TOKEN="<access token>"           # read from a mode-600 file, never inline
export VER="0.178.0"
export PLATFORMS="darwin-arm64 linux-x64"   # push only what you need
```

## Procedure

### 1. Resolve the version

```bash
curl -sf https://registry.npmjs.org/@openai/codex \
  | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d["dist-tags"]["latest"])'
```

Use `latest` only. The `alpha` dist-tag points at a newer prerelease and the packument has hundreds of `release-*` tags. Do not push alphas unless asked.

Confirm each platform version exists in the packument before downloading:

```bash
curl -sf https://registry.npmjs.org/@openai/codex \
  | python3 -c '
import json,sys,os
d=json.load(sys.stdin); ver=os.environ["VER"]
for p in [""]+["-"+x for x in os.environ["PLATFORMS"].split()]:
    v=d["versions"][ver+p]["dist"]; print(ver+p, v["tarball"], v["integrity"])'
```

### 2. Download and verify

```bash
mkdir -p codex-$VER && cd codex-$VER
for suffix in "" $(for p in $PLATFORMS; do echo "-$p"; done); do
  f="codex-$VER$suffix.tgz"
  curl -sfLO "https://registry.npmjs.org/@openai/codex/-/$f"
  want=$(curl -sf https://registry.npmjs.org/@openai/codex \
    | python3 -c "import json,sys; print(json.load(sys.stdin)['versions']['$VER$suffix']['dist']['integrity'])")
  got="sha512-$(openssl dgst -sha512 -binary "$f" | base64)"
  [ "$want" = "$got" ] && echo "OK  $f" || { echo "BAD $f"; exit 1; }
done
```

Verified 2026-12-16: `codex-0.178.0-darwin-arm64.tgz` sha512 matched the registry `dist.integrity`.

### 3. Upload

All tarballs go under the **same** package path:

```bash
for f in codex-$VER*.tgz; do
  curl -sf --retry 3 --max-time 1800 \
    -H "Authorization: Bearer $REG_TOKEN" \
    -T "$f" \
    "$REG_URL/$NPM_REPO/@openai/codex/-/$f" && echo "uploaded $f"
done
```

Order does not matter. Push the stub `codex-$VER.tgz` and every platform tarball at the **same** version. A stub without its platform version installs fine and then fails at first run with `Missing optional dependency`.

### 4. Confirm the packument on the mirror

```bash
curl -sf -H "Authorization: Bearer $REG_TOKEN" \
  "$REG_URL/api/npm/$NPM_REPO/@openai/codex" \
  | python3 -c '
import json,sys,os; d=json.load(sys.stdin); ver=os.environ["VER"]
print("latest:", d["dist-tags"].get("latest"))
print(sorted(v for v in d["versions"] if v.startswith(ver)))'
```

Expected: `latest` == `$VER`, and the versions list contains `$VER` plus `$VER-<platform>` for every platform you pushed. If a platform version is missing here, pnpm **will not** find it. Indexing can lag a few seconds on large files. Re-run.

### 5. Verify with a real install

On a machine that uses the mirror (or locally with `--registry`):

```bash
pnpm add -g @openai/codex@$VER --registry "$REG_URL/api/npm/$NPM_REPO/"
codex --version          # expect: codex-cli 0.178.0
```

Also confirm the platform version was fetched and resolves from the stub, not just the metadata:

```bash
cd "$(pnpm root -g)/@openai/codex"
node -e 'console.log(require.resolve("@openai/codex-darwin-arm64/package.json"))'
ls "$(dirname "$(node -e 'console.log(require.resolve("@openai/codex-darwin-arm64/package.json"))')")/vendor/aarch64-apple-darwin/bin/codex"
```

Metadata-only presence is not "available". Only `codex --version` running the native binary counts.

## Traps

- **Alias resolution needs the platform version in the mirror's packument.** pnpm resolves `npm:@openai/codex@0.178.0-darwin-arm64` by reading the `@openai/codex` packument from the configured registry and picking that exact version. Artifactory builds the packument from uploaded tarballs. If the upload went to the wrong path (e.g. `@openai/codex-darwin-arm64/`), the file exists but the alias never resolves.
- **Upload path is NOT the alias name.** `@openai/codex-darwin-arm64` is a local alias in `node_modules`. The registry path is always `@openai/codex/-/codex-VER-darwin-arm64.tgz`.
- **Large files.** 140-160 MB per platform. Use `--max-time` and `--retry`. Check the repo's max upload size and any reverse-proxy body limit.
- **Xray.** Security scans can quarantine a version and return 403 on download even though the upload succeeded. A big static Rust binary bundling gstreamer dylibs is a plausible target. Check Xray before assuming the upload path is wrong. Workaround is a policy exception or an older approved version, not a re-upload.
- **`os`/`cpu` constraints.** Platform versions declare `os` and `cpu`. pnpm skips non-matching optional deps silently. If you pushed `linux-x64` and the user is on `linux-arm64`, install succeeds and `codex` fails at first run.
- **Push only the platforms you need.** Six platforms is ~900 MB. Default to the OS/arch of the consuming machines.
- **Escape hatch:** if alias resolution cannot be made to work, unpack the platform tarball and copy `package/vendor/<triple>/` into the installed stub at `<global node_modules>/@openai/codex/vendor/<triple>/`. The shim's fallback finds it there. Document when used; it is not tracked by the package manager.
- **Stub's `engines.node >= 16`.** Trivial, but old corp Node images may be older. Native binary itself does not need Node after `execve`.

## Updating to a new version

Same five steps. Nothing to delete. Artifactory moves `latest` to the highest non-prerelease version on upload. The platform dist-tags (`darwin-arm64`, `linux-x64`) also update; harmless.

## Quick reference

```bash
VER=0.178.0; PLATFORMS="darwin-arm64 linux-x64"
mkdir -p codex-$VER && cd codex-$VER
for s in "" $(for p in $PLATFORMS; do echo "-$p"; done); do
  curl -sfLO "https://registry.npmjs.org/@openai/codex/-/codex-$VER$s.tgz"
done
# verify sha512 (step 2), then:
for f in codex-$VER*.tgz; do
  curl -sf --retry 3 --max-time 1800 -H "Authorization: Bearer $REG_TOKEN" \
    -T "$f" "$REG_URL/$NPM_REPO/@openai/codex/-/$f"
done
curl -sf -H "Authorization: Bearer $REG_TOKEN" "$REG_URL/api/npm/$NPM_REPO/@openai/codex" \
  | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d["dist-tags"]["latest"], sorted(d["versions"])[-8:])'
pnpm add -g @openai/codex@$VER --registry "$REG_URL/api/npm/$NPM_REPO/" && codex --version
```

## References

- npm: https://www.npmjs.com/package/@openai/codex
- Source for the shim and release layout: https://github.com/openai/codex/tree/main/codex-cli
- Artifactory npm registry docs: https://jfrog.com/help/r/jfrog-artifactory-documentation/npm-registry

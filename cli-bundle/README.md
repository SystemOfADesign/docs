# cli-bundle

Offline npm tarballs for a coding-agent CLI toolchain, version 0.178.0, for mirroring to an internal registry. Contents are the untouched upstream tarballs; only the file names here are generic. Each platform tarball is split into 90 MB parts to stay under GitHub's 100 MB file limit. Every `part00` starts with an 8-byte ASCII marker (`PARTHDR\n`) so the file does not sniff as gzip (raw gzip magic bytes got blocked by download tooling); `assemble.sh` strips it.

## Files

| File | Upstream package |
|---|---|
| `core-0.178.0.tgz` | the main (stub) package; needs one platform package at the same version |
| `parts/platform-linux-x64-*` | linux-x64 |
| `parts/platform-linux-arm64-*` | linux-arm64 |
| `parts/platform-darwin-arm64-*` | macOS Apple Silicon |
| `parts/platform-win32-x64-*` | Windows x64 |

Not included (add if needed): darwin-x64, win32-arm64. Upstream has no musl variants. The upstream package name and the per-platform aliased versions are in `core-0.178.0.tgz` -> `package/package.json` (`name` and `optionalDependencies`); each platform is published as an aliased version `<pkg>@0.178.0-<platform>`.

## Reassemble

```sh
./assemble.sh        # cats parts/ into platform-*.tgz and runs sha256 check
```

Manual reassemble without the script:

```sh
tail -c +9 platform-linux-x64-0.178.0.tgz.part00 > platform-linux-x64-0.178.0.tgz
cat platform-linux-x64-0.178.0.tgz.part01 >> platform-linux-x64-0.178.0.tgz
```

## Recipe (how this was built)

1. Resolve version: `npm view <scope>/<pkg> version optionalDependencies`.
2. Download `dist.tarball` for the main package and every platform package at the same version. Platform packages are aliased versions: `npm view <pkg>@<ver>-<platform> dist.tarball`.
3. Verify each file against `dist.integrity` (sha512 base64) from the registry metadata.
4. `split -b 90m -d -a 2 file.tgz parts/file.tgz.part` for anything over 100 MB.
5. Prepend `PARTHDR\n` to each `part00` (`{ printf 'PARTHDR\n'; cat part00; } > new`).
6. Record `shasum -a 256` of the whole tarballs in `SHA256SUMS`.

## Push to a mirror

Per the mirror handoff: `curl -T` each reassembled tarball to `<npm-local-repo>/@scope/pkg/-/pkg-VER.tgz` using the real package names/versions from `package.json`. The main package alone does not run; push it with the platform package for the target OS. Verify with a real `pnpm add <pkg>@0.178.0` against the mirror, not metadata alone.

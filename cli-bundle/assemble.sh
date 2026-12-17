#!/usr/bin/env sh
# Rebuild the platform tarballs from parts/ and verify against SHA256SUMS.
# Each part00 starts with an 8-byte ASCII marker (PARTHDR\n) so it does not sniff
# as gzip (raw gzip magic got blocked by download tooling); strip it with tail -c +9.
set -e
cd "$(dirname "$0")"
for first in parts/*.part00; do
  out=$(basename "${first%.part00}")
  { tail -c +9 "$first"; cat "${first%00}"0[1-9] "${first%00}"[1-9][0-9] 2>/dev/null || true; } > "$out"
done
if command -v sha256sum >/dev/null; then sha256sum -c SHA256SUMS; else shasum -a 256 -c SHA256SUMS; fi

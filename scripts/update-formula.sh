#!/usr/bin/env bash
# Bump Formula/curlix.rb to the latest curlix-io/curlix release.
set -euo pipefail
TAG="$(curl -fsSL https://api.github.com/repos/curlix-io/curlix/releases/latest | sed -n 's/.*"tag_name": *"v\([^"]*\)".*/\1/p' | head -1)"
[ -n "$TAG" ] || { echo "no latest tag"; exit 1; }
CUR="$(sed -n 's/.*version "\([^"]*\)".*/\1/p' Formula/curlix.rb | head -1)"
[ "$TAG" = "$CUR" ] && { echo "already $CUR"; exit 0; }
TMP="$(mktemp)"; trap 'rm -f "$TMP"' EXIT
curl -fsSL "https://github.com/curlix-io/curlix/releases/download/v$TAG/checksums.txt" -o "$TMP"
sha() { awk -v f="curlix_${TAG}_$1.tar.gz" '$2==f{print $1}' "$TMP"; }
python3 - "$TAG" "$(sha darwin_arm64)" "$(sha darwin_amd64)" "$(sha linux_arm64)" "$(sha linux_amd64)" <<'PY'
import re, sys
tag, da, di, la, li = sys.argv[1:6]
assert all(len(x) == 64 for x in (da, di, la, li)), "bad checksum"
p = "Formula/curlix.rb"; t = open(p).read()
t = re.sub(r'version "[^"]+"', f'version "{tag}"', t, count=1)
shas = iter([da, di, la, li])
t = re.sub(r'sha256 "[0-9a-f]{64}"', lambda m: f'sha256 "{next(shas)}"', t)
open(p, "w").write(t); print("bumped to", tag)
PY

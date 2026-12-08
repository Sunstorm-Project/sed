#!/bin/sh
# sed/test.sh — runs on the Solaris 7 VM after pkgadd of SSTsed.
# Exit 0 = pass; non-zero = fail.

set -e
SST_PREFIX="${SST_PREFIX:-/opt/sst}"
SED=${SST_PREFIX}/bin/sed

[ -x "$SED" ] || { echo "FAIL: $SED not executable"; exit 1; }
file "$SED" | grep -qi sparc \
    || { echo "FAIL: $SED is not SPARC ELF: $(file $SED)"; exit 1; }

$SED --version | head -1

# Basic substitution
result=$(printf "hello world\n" | $SED 's/world/sed/')
[ "$result" = "hello sed" ] || { echo "FAIL: basic substitution"; exit 1; }

# Global substitution
result=$(printf "a:b:c:d\n" | $SED 's/:/-/g')
[ "$result" = "a-b-c-d" ] || { echo "FAIL: global substitution"; exit 1; }

# Regex with capture group
result=$(printf "firstname lastname\n" | $SED -E 's/([a-z]+) ([a-z]+)/\2 \1/')
[ "$result" = "lastname firstname" ] || { echo "FAIL: regex capture"; exit 1; }

# Address range + delete
result=$(printf "one\ntwo\nthree\nfour\n" | $SED '2,3d' | tr '\n' ' ')
[ "$result" = "one four " ] || { echo "FAIL: address range delete"; exit 1; }

# In-place with backup (common workflow)
tmp=/tmp/sst-sed-test.$$
trap 'rm -f "$tmp" "$tmp.bak"' EXIT
printf "foo\n" > "$tmp"
$SED -i.bak 's/foo/bar/' "$tmp"
[ "$(cat "$tmp")"     = "bar" ] || { echo "FAIL: in-place edit"; exit 1; }
[ "$(cat "$tmp.bak")" = "foo" ] || { echo "FAIL: backup not created"; exit 1; }

echo "PASS: sed smoke test"

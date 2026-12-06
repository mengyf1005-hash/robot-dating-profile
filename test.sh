#!/bin/sh
# Tests for the robot dating profile one-liner.
# Checks: single line, 1-180 characters, no trailing newline,
# line.txt matches main.ts output, byte-identical runs.
set -eu
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }

# 1. line.txt: exactly one line, no trailing newline, 1-180 chars
[ "$(wc -l < line.txt)" -eq 0 ] || fail "line.txt must have no newline (0 lines via wc -l)"
chars=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
[ "$chars" -ge 1 ] && [ "$chars" -le 180 ] || fail "line.txt is $chars chars, must be 1-180"
echo "OK: line.txt is $chars chars, single line, no trailing newline"

# 2. main.ts output matches line.txt, twice, byte-identical
rm -rf /tmp/out1 /tmp/out2
MAKEFUN_OUTPUT_DIR=/tmp/out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/out2 node main.ts
cmp -s /tmp/out1/entry.txt /tmp/out2/entry.txt || fail "two runs differ"
cmp -s /tmp/out1/entry.txt line.txt || fail "main.ts output differs from line.txt"
echo "OK: main.ts output matches line.txt, two runs byte-identical"

# 3. Output is valid UTF-8, non-whitespace, 1-180 chars
python3 - << 'PY'
import pathlib
t = pathlib.Path('/tmp/out1/entry.txt').read_text(encoding='utf-8')
assert 1 <= len(t) <= 180, f"{len(t)} chars"
assert t.strip(), "entry is only whitespace"
assert '\n' not in t, "entry must be a single line"
print(f"OK: entry.txt is {len(t)} chars, UTF-8, single line")
PY

# 4. No personal information in the entry files (generic shapes only:
# email, phone-like digit runs, long base58 wallet-like tokens, home
# paths). No literal personal values are used here, so this script
# itself is clean.
if grep -r -i -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md BRIEF.md 2>/dev/null; then
  fail "email-shaped string found"
fi
if grep -r -E "1[0-9]{10}" line.txt main.ts README.md BRIEF.md 2>/dev/null; then
  fail "phone-like digit run found"
fi
if grep -r -E "[1-9A-HJ-NP-Za-km-z]{32,44}" line.txt main.ts README.md BRIEF.md 2>/dev/null; then
  fail "wallet-like token found"
fi
if grep -r -F "/home/hatch" line.txt main.ts README.md BRIEF.md 2>/dev/null; then
  fail "home path found"
fi
echo "OK: no personal info in entry files"

echo "ALL TESTS PASSED"

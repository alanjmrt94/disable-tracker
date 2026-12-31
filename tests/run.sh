#!/usr/bin/env bash
# Tests de CLI que no mutan Tracker ni el host.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

BIN="$ROOT_DIR/disable-tracker"
VERSION="$(tr -d '[:space:]' <"$ROOT_DIR/VERSION")"
fail=0

pass() { printf 'ok  %s\n' "$1"; }
bad() {
  printf 'FAIL %s\n' "$1"
  fail=1
}

assert_eq() {
  local name="$1" got="$2" want="$3"
  if [[ "$got" == "$want" ]]; then
    pass "$name"
  else
    bad "$name (got '$got', want '$want')"
  fi
}

assert_grep() {
  local name="$1" haystack="$2" needle="$3"
  if grep -Fq -- "$needle" <<<"$haystack"; then
    pass "$name"
  else
    bad "$name (missing '$needle')"
  fi
}

assert_not_grep() {
  local name="$1" haystack="$2" needle="$3"
  if grep -Fq -- "$needle" <<<"$haystack"; then
    bad "$name (unexpected '$needle')"
  else
    pass "$name"
  fi
}

bash -n "$BIN"
pass "bash -n"

out="$("$BIN" --version)"
assert_eq "--version" "$out" "disable-tracker ${VERSION}"

# Prefijo tipo ~/.local: el binario no tiene VERSION al lado.
tmpdir="$(mktemp -d)"
mkdir -p "$tmpdir/bin" "$tmpdir/share/doc/disable-tracker"
cp "$BIN" "$tmpdir/bin/disable-tracker"
cp "$ROOT_DIR/VERSION" "$tmpdir/share/doc/disable-tracker/VERSION"
out="$("$tmpdir/bin/disable-tracker" --version)"
assert_eq "--version from prefix share/doc" "$out" "disable-tracker ${VERSION}"
rm -rf "$tmpdir"

out="$("$BIN" -V)"
assert_eq "-V" "$out" "disable-tracker ${VERSION}"

out="$(UI_LANG=en "$BIN" help)"
assert_grep "help en usage" "$out" "Usage:"
assert_grep "help en version flag" "$out" "--version"

out="$(UI_LANG=es "$BIN" help)"
assert_grep "help es uso" "$out" "Uso:"
assert_grep "help es version flag" "$out" "--version"

set +e
err="$(UI_LANG=en "$BIN" nope 2>&1)"
status=$?
set -e
assert_eq "unknown exits 1" "$status" "1"
assert_grep "unknown interpolates arg" "$err" "unknown command: nope"

out="$(UI_LANG=en "$BIN" --dry-run --yes disable)"
assert_grep "dry-run names localsearch unit" "$out" "stop/disable localsearch-3.service"
assert_grep "dry-run names mask unit" "$out" "mask --user localsearch-3.service"
assert_not_grep "dry-run does not apply" "$out" "neutralized (aggressive)"

out="$(UI_LANG=es "$BIN" --dry-run --yes disable)"
assert_grep "dry-run es names unit" "$out" "stop/disable localsearch-3.service"

out="$(UI_LANG=en "$BIN" --dry-run --yes restore)"
assert_grep "dry-run restore" "$out" "would restore the indexer"

out="$("$BIN" status)"
assert_grep "status snapshot line" "$out" "snapshot:"

if command -v man >/dev/null 2>&1; then
  man --warnings -E UTF-8 -l "$ROOT_DIR/man/disable-tracker.1" >/dev/null
  pass "man en warnings"
  man --warnings -E UTF-8 -l "$ROOT_DIR/man/es/man1/disable-tracker.1" >/dev/null
  pass "man es warnings"
fi

if [[ "$fail" -ne 0 ]]; then
  echo "tests failed"
  exit 1
fi

echo "tests OK"

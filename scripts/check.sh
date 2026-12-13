#!/usr/bin/env bash
set -euo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"

if [ -n "${PION_TOOLCHAIN_DIR:-}" ] && [ -x "$PION_TOOLCHAIN_DIR/bin/pionc" ]; then
  export PATH="$PION_TOOLCHAIN_DIR/bin:$PATH"
  export PION_QBE="${PION_QBE:-$PION_TOOLCHAIN_DIR/bin/qbe}"
  export PION_RT_LIB="${PION_RT_LIB:-$PION_TOOLCHAIN_DIR/lib/libpionrt.a}"
elif [ -n "${PIONC:-}" ]; then
  export PATH="$(dirname -- "$PIONC"):$PATH"
fi

PIONC_BIN="${PIONC:-pionc}"
echo "== toolchain =="
"$PIONC_BIN" --version

echo "== 1/6 pionc fmt --check =="
"$PIONC_BIN" fmt --check --json .
"$PIONC_BIN" fmt --check --json examples/md_shots

echo "== 2/6 hygiene gate =="
python3 scripts/check-hygiene.py --root .

echo "== 3/6 pionc check (workspace + tests) =="
"$PIONC_BIN" check --locked --include-tests --json .

echo "== 4/6 pionc test (debug) =="
"$PIONC_BIN" test --locked --json .

echo "== 5/6 pionc test (release) =="
"$PIONC_BIN" test --release --locked --json .

echo "== 6/6 pionc check examples/md_shots =="
"$PIONC_BIN" check --locked --json examples/md_shots

echo "ALL CHECKS PASSED"

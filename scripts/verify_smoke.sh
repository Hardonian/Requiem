#!/usr/bin/env bash
set -euo pipefail
REQUIEM_BIN="${REQUIEM_BIN:-./build/requiem}"
RESULT_DIR="$(dirname "$REQUIEM_BIN")"
"$REQUIEM_BIN" cas gc --cas .requiem/cas/v2
"$REQUIEM_BIN" exec run --request docs/examples/exec_request_smoke.json --out "$RESULT_DIR/smoke_result.json"
"$REQUIEM_BIN" exec replay --request docs/examples/exec_request_smoke.json --result "$RESULT_DIR/smoke_result.json" --cas .requiem/cas/v2

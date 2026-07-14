#!/bin/bash
set -euo pipefail

case "${1:-}" in
  base)
    pnpm vitest tests/persistSync.test.tsx -t "can persist state"
    ;;
  new)
    pnpm vitest tests/persistSync.test.tsx -t "falls back when createJSONStorage receives an incomplete storage object"
    ;;
  *)
    echo "usage: ./test.sh {base|new}"
    exit 1
    ;;
esac

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source tools/lean_env.sh
export UV_CACHE_DIR="${UV_CACHE_DIR:-$PWD/.local/uv-cache}"

download=(--download)
if [[ "${1:-}" == --cached ]]; then
  download=()
  shift
fi

for tool in uv lake pdftotext; do
  if ! command -v "$tool" >/dev/null; then
    printf 'Install %s before regenerating. See REPRODUCE.md.\n' "$tool" >&2
    exit 1
  fi
done

uv sync --frozen
if [[ ${#download[@]} -gt 0 ]]; then
  uv run --offline --frozen --no-sync python tools/acquire.py "${download[@]}"
fi
tools/run_all.sh
exec uv run --offline --frozen --no-sync python tools/viewer.py "$@"

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source tools/lean_env.sh
export UV_CACHE_DIR="${UV_CACHE_DIR:-$PWD/.local/uv-cache}"
runner=(uv run --offline --frozen --no-sync python)
mkdir -p .local/run

stage() {
  local name="$1"
  shift
  "$@" | tee ".local/run/$name.log"
}

stage acquire "${runner[@]}" tools/acquire.py
stage extraction "${runner[@]}" tools/extract.py
stage structure "${runner[@]}" tools/parse.py
stage references "${runner[@]}" tools/references.py
stage generation "${runner[@]}" tools/generate_lean.py
stage build "${runner[@]}" tools/build_lean.py
stage lean_mutations "${runner[@]}" tests/lean_mutations.py
stage audit_all tools/audit.sh
stage table_examples lake env lean tests/ReferenceCounts.lean
stage checks "${runner[@]}" tools/checks.py
stage verification "${runner[@]}" tools/verify.py
for test in placeholders placeholder_boundaries subsection_margins illustration_boundaries provision_structure reference_verdicts round3_reference_verdicts reference_scopes stable_fault_ids numbering_evidence audit_source; do
  stage "$test" "${runner[@]}" "tests/$test.py"
done
stage hashes "${runner[@]}" tools/hash_outputs.py
stage report "${runner[@]}" tools/report.py

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source tools/lean_env.sh
python3 tools/audit_source.py
output=$(lake env lean MyLaw/Audit.lean)
printf '%s\n' "$output"
if grep -Eq "depends on axioms:.*(sorryAx|Lean.ofReduceBool|Lean.trustCompiler)" <<< "$output"; then
  echo "FAIL: audit theorem depends on a forbidden axiom"
  exit 1
fi

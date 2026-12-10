#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source tools/lean_env.sh
python3 tools/audit_source.py
lake env lean tests/AuditAll.lean

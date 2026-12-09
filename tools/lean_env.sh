#!/usr/bin/env bash
# Prefer a workspace-local elan when the pilot installed one.
if [[ -x "$PWD/.local/elan/bin/lake" ]]; then
  export ELAN_HOME="$PWD/.local/elan"
  export PATH="$ELAN_HOME/bin:$PATH"
fi

"""Lean code is scanned even when a quote contains a forbidden token."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))
from audit_source import forbidden

assert not forbidden('def quote := "unsafe or \\"axiom\\""')
assert forbidden('def quote := "unsafe"\ntheorem missing : False := by sorry') == [(2, "sorry")]
print("audit ignores quoted tokens and detects a forbidden tactic")

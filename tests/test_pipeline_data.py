"""Include the standalone corpus checks in unittest discovery."""

import subprocess
import sys
import unittest
from pathlib import Path

from audit_inputs import NEEDS_CORPUS

ROOT = Path(__file__).resolve().parents[1]


class PipelineChecks(unittest.TestCase):
    def check_script(self, name):
        result = subprocess.run([sys.executable, str(ROOT / f"tests/{name}.py")],
                                cwd=ROOT, capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertTrue(result.stdout.strip(), f"{name} printed no evidence")
        self.assertNotIn("SKIP:", result.stdout)

    def test_audit_source(self):
        self.check_script("audit_source")


def corpus_check(name):
    @unittest.skipUnless((ROOT / "data/parsed").is_dir(), NEEDS_CORPUS)
    def test(self):
        self.check_script(name)
    return test


for script in (
    "placeholders", "placeholder_boundaries", "subsection_margins", "illustration_boundaries",
    "provision_structure", "reference_verdicts", "round3_reference_verdicts", "reference_scopes",
    "stable_fault_ids", "numbering_evidence",
):
    setattr(PipelineChecks, f"test_{script}", corpus_check(script))

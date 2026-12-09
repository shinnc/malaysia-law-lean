"""Derive the landing page counts from the public audit evidence."""

import csv
import re
from collections import Counter

from common import ROOT, dump, load

STATS = ROOT / "results/landing-stats.json"
RELEASE = "docs/VERIFICATION.md"


def derive():
    with (ROOT / "results/faults.csv").open(encoding="utf-8", newline="") as stream:
        findings = list(csv.DictReader(stream))
    verdicts = Counter(row["verdict"] for row in findings)
    genuine = [row for row in findings if row["verdict"] == "genuine"]
    citations = {(row["location_id"], row["page"], row["quote"]) for row in genuine
                 if row["kind"] != "editorial_repeal_note"}
    refs = "\n".join(path.read_text(encoding="utf-8") for path in (ROOT / "MyLaw/Refs").glob("*.lean"))
    data = "\n".join(path.read_text(encoding="utf-8") for path in (ROOT / "MyLaw/Data").glob("*.lean"))
    source = "\n".join(path.read_text(encoding="utf-8") for path in (ROOT / "MyLaw").rglob("*.lean"))
    release = (ROOT / RELEASE).read_text(encoding="utf-8")

    def count(pattern, contents):
        return len(re.findall(pattern, contents, re.MULTILINE))

    def recorded(pattern):
        match = re.search(pattern, release)
        if match is None:
            raise ValueError(f"Missing audit evidence in {RELEASE}: {pattern}")
        return tuple(map(int, match.groups()))

    rows = sum(map(int, re.findall(r"_referenceCount : \w+_allRefs\.length = (\d+)", refs)))
    unchecked = sum(map(int, re.findall(r"_uncheckedCount : \w+_unchecked\.length = (\d+)", refs)))
    inactive = count(r"^theorem \w+_inactive :", refs)
    absent = count(r"^theorem \w+_absent :", refs)
    unresolved = unchecked + inactive + absent
    provisions = count(r'^\s+⟨"[^"]+", \d+, \.\w+, \.\w+, "[a-f0-9]{64}"⟩', data)
    live_theorems = count(r"^theorem refs_\w+_checked : allLive ", refs)
    public, private = recorded(r"all-theorem audit found (\d+) public and (\d+) private theorems")
    out, context, ambiguous = recorded(
        r"(\d+) out-of-corpus, (\d+) context-not-supported, and (\d+) ambiguous target rows"
    )
    jobs, = recorded(r"Build completed successfully \((\d+) jobs\)")
    if (rows, rows - unresolved, unresolved) != recorded(
        r"Stage 4: (\d+) target rows, (\d+) resolved, (\d+) unresolved"
    ) or unchecked != out + context + ambiguous:
        raise ValueError("Stage 4 counts differ from the Lean reference partition")
    if (provisions, rows, live_theorems, inactive + absent) != recorded(
        r"Stage 5: (\d+) provisions, \d+ root groups, (\d+) reference rows,"
        r" (\d+) live-reference theorems, (\d+) failure theorems"
    ):
        raise ValueError("Stage 5 counts differ from the Lean data")

    ref_counts = "MyLaw/Refs/*_referenceCount and *_uncheckedCount theorems"
    audit = RELEASE + " (all-theorem audit, repeat with tests/AuditAll.lean)"
    faults = "results/faults.csv"
    return {
        key: {"value": value, "source": evidence}
        for key, value, evidence in (
            ("documents", len(load(ROOT / "results/sources.json")), "results/sources.json"),
            ("reference_rows", rows, ref_counts),
            ("resolved", rows - unresolved, "MyLaw/Refs (partition less unresolved rows)"),
            ("unresolved", unresolved, "MyLaw/Refs (unchecked counts plus inactive and absent proofs)"),
            ("out_of_corpus", out, RELEASE + " (Stage 4 outcome breakdown)"),
            ("inactive", inactive, "MyLaw/Refs/*Faults_*.lean (inactive target proofs)"),
            ("context_not_supported", context, RELEASE + " (Stage 4 outcome breakdown)"),
            ("absent", absent, "MyLaw/Refs/*Faults_*.lean (absent target proofs)"),
            ("ambiguous", ambiguous, RELEASE + " (Stage 4 outcome breakdown)"),
            ("provisions", provisions, "MyLaw/Data/*.lean (provision records)"),
            ("findings", len(findings), faults),
            ("genuine", verdicts["genuine"], faults),
            ("historical", verdicts["historical"], faults),
            ("textual_faults", len(citations), faults + " (distinct genuine citations)"),
            ("editorial_notes", sum(row["kind"] == "editorial_repeal_note" for row in genuine), faults),
            ("theorems", public + private, audit),
            ("public_theorems", public, audit),
            ("private_theorems", private, audit),
            ("source_theorems", count(r"^\s*(?:private )?theorem ", source), "MyLaw/**/*.lean (theorem declarations)"),
            ("live_theorems", live_theorems, "MyLaw/Refs/*.lean (allLive proofs)"),
            ("failure_theorems", inactive + absent, "MyLaw/Refs/*Faults_*.lean (inactive and absent target proofs)"),
            ("build_jobs", jobs, RELEASE + " (lake build output)"),
        )
    }


if __name__ == "__main__":
    counts = derive()
    dump(STATS, counts)
    for name, item in counts.items():
        print(f"{name:24} {item['value']:>5,}  {item['source']}")

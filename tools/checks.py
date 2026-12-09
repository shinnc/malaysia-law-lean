"""Find textual and numbering candidates, then attach Lean table checks."""

import csv
import hashlib
import re
from collections import Counter, defaultdict

from common import PARSED, RESULTS, dump, load
from parse import PARSE_OVERRIDES
from references import Catalog
from review_pages import page_text

FIELDS = ("id", "family", "kind", "basis", "document", "location_id", "quote", "page", "end_page",
          "reprint_as_at", "current_reprint_status", "historical", "reference_id", "note")
FAMILIES = ("reference", "numbering", "wording", "logic", "outdated")
BASES = ("table-checked", "mechanical")
NUM = re.compile(r"\d+[a-z]*", re.I)


def fault(document, unit, family, kind, basis, quote, page, note, *, end_page=None, historical=False, ref=None):
    identity = f"{document['id']}|{unit}|{page}|{quote}|{kind}"
    identifier = ref["id"].rsplit("-r", 1)[1] if ref and basis == "table-checked" else (
        hashlib.sha256(identity.encode()).hexdigest()[:16]
    )
    return dict(zip(FIELDS, (
        identifier, family, kind, basis, document["id"],
        unit, quote, page, end_page or page, document["reprint_as_at"], "could not check", historical,
        ref["id"] if ref else None, note,
    ), strict=True))


def designation_evidence(unit, document):
    if unit["status_evidence"] and unit["status_evidence"]["source"] == "printed placeholder":
        evidence = unit["status_evidence"]
        return evidence["quote"], evidence["page"]
    if unit["kind"] in {"s", "art"}:
        layout = page_text(document["id"], unit["page"])
        marker = r"\s*".join(map(re.escape, unit["label"]))
        found = re.search(rf"^\s*[*†‡]?\s*{marker}\.(?=\s|$).*$", layout, re.I | re.M)
        if found:
            return found[0].strip(), unit["page"]
    if unit["kind"] == "item":
        if unit["lines"]:
            line = unit["lines"][0]
            return line["text"], line["page"]
        pattern = rf"^\s*{re.escape(unit['label'])}\.(?=\s|$).*$"
        line = re.search(pattern, page_text(document["id"], unit["page"]), re.I | re.M)
        if line:
            return line[0].strip(), unit["page"]
    if unit["lines"]:
        line = unit["lines"][0]
        if unit["kind"] in {"s", "art"}:
            return line["text"], line["page"]
        return f"({unit['label']}) {line['text']}", line["page"]
    return f"({unit['label']})", unit["page"]


def numbering(document):
    siblings = defaultdict(list)
    extracts = PARSE_OVERRIDES.get(document["id"], {}).get("selected_extracts", {}).get("unit")
    for unit in document["units"]:
        kind = unit["kind"]
        if kind in {"s", "art"}:
            siblings[document["id"], kind].append(unit)
        elif kind in {"clause", "subsection", "paragraph", "subparagraph", "item"}:
            if extracts and unit["parent"] == extracts:
                continue  # This table prints selected extracts from a different instrument.
            siblings[unit["parent"], kind].append(unit)
    for (_, kind), group in siblings.items():
        positions = defaultdict(list)
        for unit in group:
            positions[unit["label"]].append(unit)
        for label, duplicates in positions.items():
            if len(duplicates) > 1:
                quote, page = designation_evidence(duplicates[1], document)
                pages = ", ".join(str(unit["page"]) for unit in duplicates)
                yield fault(document, duplicates[1]["id"], "numbering", "duplicate_designation", "mechanical",
                            quote, page, f"Designation {label} occurs {len(duplicates)} times in the parsed"
                            f" sibling group (PDF pages {pages}).")
        roman = {value: index for index, value in enumerate(
            "i ii iii iv v vi vii viii ix x xi xii xiii xiv xv xvi xvii xviii xix xx".split(), 1
        )}
        labels = {unit["label"] for unit in group}
        roman_group = {"i", "ii"} <= labels <= roman.keys()
        chosen = {}
        for unit in group:
            label = unit["label"]
            if NUM.fullmatch(label):
                key = int(re.match(r"\d+", label)[0])
            elif roman_group:
                key = roman[label]
            elif kind == "paragraph" and len(label) == 1 and label.isalpha():
                key = ord(label.lower()) - ord("a") + 1
            else:
                continue
            chosen.setdefault(key, unit)
        keys = sorted(chosen)
        for left, right in zip(keys, keys[1:]):
            if right - left <= 1:
                continue
            unit = chosen[right]
            quote, page = designation_evidence(unit, document)
            before = chosen[left]
            yield fault(document, unit["id"], "numbering", "numbering_gap", "mechanical", quote, page,
                        f"Parsed sequence jumps from {before['label']} (PDF page {before['page']}) to"
                        f" {unit['label']} (PDF page {unit['page']}).")


def footnote_repeals(document, refs):
    for ref in refs:
        if note := ref["editorial_repeal"]:
            yield fault(document, ref["location_id"], "outdated", "editorial_repeal_note",
                        "mechanical", ref["quote"], ref["page"],
                        f"AGC footnote on PDF page {note['page']} says “{note['quote']}”.",
                        end_page=ref["end_page"], historical=True, ref=ref)


def audit_references(document, refs, certificates):
    for ref in refs:
        target = ref["target"]
        resolution = ref["resolution"]
        mechanism = None
        if resolution in {"absent", "inactive"}:
            kind = "dangling_reference" if resolution == "absent" else "reference_to_inactive"
            detail = f"Target {target}. {ref['reason']}."
            theorem = certificates[ref["id"]]
            if not ref["explicit_repeal"]:
                yield fault(document, ref["location_id"], "reference", kind, "table-checked",
                            ref["quote"], ref["page"], f"{detail} Lean: {theorem}.",
                            end_page=ref["end_page"], historical=ref["historical"], ref=ref)
            if resolution == "absent" and re.search(r"\bof this (Act|Code|Constitution)\b", ref["quote"], re.I):
                mechanism = ("this_act_missing", f"Express internal scope points to absent target {target}.")
        if mechanism:
            yield fault(document, ref["location_id"], "reference", mechanism[0], "mechanical", ref["quote"],
                        ref["page"], mechanism[1], end_page=ref["end_page"], ref=ref)


def main():
    catalog = Catalog([load(PARSED / "structure" / f"{row['id']}.json")
                       for row in load(PARSED / "extraction.json")])
    refs = defaultdict(list)
    for ref in load(PARSED / "references.json"):
        refs[ref["document"]].append(ref)
    certificates = load(PARSED / "certificates.json")
    all_faults = []
    for doc, document in catalog.docs.items():
        findings = [*numbering(document), *footnote_repeals(document, refs[doc]),
                    *audit_references(document, refs[doc], certificates)]
        print(f"{doc}: {dict(sorted(Counter(row['kind'] for row in findings).items()))}", flush=True)
        all_faults.extend(findings)
    all_faults = list({row["id"]: row for row in all_faults}.values())
    summary = dict(total=len(all_faults))
    for key, labels in (("family", FAMILIES), ("kind", []), ("basis", BASES)):
        counts = Counter({label: 0 for label in labels})
        counts.update(row[key] for row in all_faults)
        summary[f"by_{key}"] = dict(sorted(counts.items()))
    dump(RESULTS / "faults.json", all_faults)
    dump(RESULTS / "summary.json", summary)
    with (RESULTS / "faults.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(all_faults)
    print(f"Stages 7 and 8: {summary}")


if __name__ == "__main__":
    main()

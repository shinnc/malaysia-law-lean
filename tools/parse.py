"""Build a page-addressed provision tree from the AGC reprint layouts."""

import random
import re
from collections import Counter

import pymupdf

from common import PARSED, RAW, RESULTS, ROOT, dump, load

# Physical PDF pages: legal text starts, schedules start, administrative tables start.
# The Act 136 appendix reproduces a separate Act, and is outside Act 136's tree.
WINDOWS = {
    "const": (19, 333, 431),
    "act388": (11, 84, 88),
    "act136": (13, 87, 87),
    "act709": (11, 101, 101),
    "act265": (11, 107, 111),
    "act56": (13, 104, 104),
    "act574": (31, 250, 250),
}
ORDINALS = "first second third fourth fifth sixth seventh eighth ninth tenth eleventh twelfth thirteenth".split()
NUMBER = re.compile(r"^([0-9]+[a-z]{0,4})\.(?=\s|$)", re.I)
MARKER = re.compile(r"^\(([0-9]+[a-z]{0,3}|[a-z]{1,5})\)(?=\s|\(|[*†‡]|$)", re.I)
SCHEDULE = re.compile(rf"^[*†‡]?\s*({'|'.join(ORDINALS)})\s+Schedule$", re.I)
HEADING = re.compile(r"^(Part|Chapter|Division|List)\s+([IVXLCDM]+[a-z]?|[0-9]+[a-z]?|[a-z]+)(?:\s*[—––-].*)?$", re.I)
STATUS = re.compile(r"^\(\s*(Deleted|Repealed|Omitted|There (?:is|are) no)\b", re.I)
DASH = r"\s*[-–—−]{1,2}\s*"
NUMBER_RANGE = re.compile(rf"^(\d+[a-z]*){DASH}(\d+[a-z]*)\.\s*(?=\()", re.I)
MARKER_RANGE = re.compile(rf"^\(([a-z]|\d+)\){DASH}\(([a-z]|\d+)\)\s*(?=\()", re.I)
STATUS_WORDS = {"deleted": "deleted", "repealed": "repealed", "omitted": "omitted",
                "there is no": "omitted", "there are no": "omitted"}
DEF_START = re.compile(
    r'^“([^”]{1,90})”(?=\s*(?:[,—–(]|\s+(?:means|includes|has|or|used|when|shall|does|in relation)\b))',
    re.I,
)
PROVISO = re.compile(r"^(?:Provided(?: further| also)? that\b|The above exception\b[^:\n]*\bprovisos:)", re.I)
EXPLANATION = re.compile(rf"^(?:(?:{'|'.join(ORDINALS)})\s+)?(Explanation|Exception)(?:\s+(\d+))?\s*-?[—–:]", re.I)
CITATION_WORD = r"(?:sub)?(?:paragraphs?|sections?)|clauses?|articles?|items?"
CITATION_TAIL = re.compile(
    rf"\b(?:{CITATION_WORD})\s*(?:(?:\d+[a-z]*)?(?:\([a-z0-9]+\))+"
    r"(?:\s*(?:,|and|or|to)\s*(?:\([a-z0-9]+\))?)*[,]?)?$", re.I
)
LIST_END = re.compile(r"[.;:—–,]$|\b(?:or|and|nor|but)$|[;:] by$", re.I)
HEADER = re.compile(
    r"^(?:\[?(?:Article \d+[a-z]*|\w+ Schedule)\]?)?\s*(?:\d+\s+)?"
    r"(?:Laws of Malaysia|Interpretation|Contracts|Employment|Evidence|Penal Code|"
    r"Personal Data Protection|Federal Constitution)(?:\s+(?:Act )?\d+)?"
    r"(?:\s+\[?(?:Article \d+[a-z]*|\w+ Schedule)\]?)?$", re.I
)
PENAL_OMISSIONS = {"18", "53", "56", "58", "65", "303", "497"}
PARSE_OVERRIDES = load(ROOT / "data/parse-overrides.json")


def visible_lines(page):
    rows = []
    for block in page.get_text("rawdict", sort=True)["blocks"]:
        for line in block.get("lines", []):
            spans = line["spans"]
            if spans:
                for span in spans:
                    span["text"] = "".join(char["c"] for char in span["chars"])
                rows.append((spans[0]["origin"][1], spans[0]["origin"][0], spans))
    grouped = []
    for y, x, spans in sorted(rows):
        if not grouped or y - grouped[-1][0] > 1.3:
            grouped.append((y, []))
        grouped[-1][1].append((x, spans))
    for _, pieces in grouped:
        ordered = sorted(pieces, key=lambda piece: piece[0])
        all_spans = [span for _, spans in ordered for span in spans]
        spans = [span for span in all_spans if span["text"].strip()]
        text = " ".join(" ".join("".join(span["text"] for span in piece) for _, piece in ordered).split())
        if not text:
            continue
        first = next((span for span in spans if span["text"].strip() not in "*†‡"), spans[0])
        number_span = next((span for span in spans if re.match(r"\d", span["text"].lstrip())), first)
        marker_x = [char["origin"][0] for span in all_spans for char in span["chars"] if char["c"] == "("]
        yield dict(text=text, x=first["bbox"][0], marker_x=marker_x, y=min(span["bbox"][1] for span in spans),
                   size=max(span["size"] for span in spans), bold="bold" in first["font"].lower(),
                   number_bold="bold" in number_span["font"].lower())


def node(identifier, label, kind, page, heading="", parent=None):
    return dict(id=identifier, label=label, kind=kind, page=page, heading=heading,
                parent=parent, status="in_force", status_evidence=None, lines=[])


def add_line(unit, text, page):
    if not text:
        return
    unit["lines"].append(dict(page=page, text=text))
    if len(unit["lines"]) == 1 and STATUS.match(text):
        mark_placeholder(unit, text, text, page)


def mark_placeholder(unit, remainder, quote, page):
    match = STATUS.match(remainder)
    unit["status"] = STATUS_WORDS[match[1].casefold()]
    unit["status_evidence"] = dict(page=page, quote=quote, source="printed placeholder")


def expand_range(first, last):
    left, right = re.fullmatch(r"(\d*)([a-z]*)", first.lower()), re.fullmatch(r"(\d*)([a-z]*)", last.lower())
    if not left[2] and not right[2] and int(left[1]) <= int(right[1]):
        return [str(n) for n in range(int(left[1]), int(right[1]) + 1)]
    if left[1] == right[1] and len(left[2]) == len(right[2]) == 1 and left[2] <= right[2]:
        return [left[1] + chr(n) for n in range(ord(left[2]), ord(right[2]) + 1)]
    raise ValueError(f"unsupported placeholder range {first}–{last}")


def contents(pages, end):
    rows = []
    for page in pages[:end - 1]:
        for raw in page["layout"].splitlines():
            line = raw.strip()
            match = NUMBER.match(line)
            span = NUMBER_RANGE.match(line)
            if match or span:
                labels = [match[1].lower()] if match else expand_range(*span.groups())
                heading = line[(match or span).end():].strip()
                rows.extend(dict(label=label, page=page["page"], heading=heading) for label in labels)
    return rows


def running_text(lines, pdf_page, doc, illustration):
    """Drop page furniture, keeping footnotes as evidence records."""
    if doc == "const" and any(line["text"] == "NOTES" for line in lines[:6]):
        return [], [dict(page=pdf_page, kind="notes_page", text="\n".join(line["text"] for line in lines))], False
    body, notes = [], []
    note_started = False
    for line in lines:
        text = line["text"]
        if line["y"] < 81 and (HEADER.fullmatch(text) or re.fullmatch(r"\[(?:\w+|Article \d+[a-z]*)|Schedule\]", text, re.I)):
            continue
        if line["y"] < 55 or re.search(r"\.indd\s+\d+|\d{2}/\d{2}/\d{4}.*[AP]M$", text):
            continue
        if re.match(r"^[*†‡]\s*(?:NOTE\s*[—–-]|This (?:Article|section|Part) has been\b)", text, re.I):
            note_started = True
        heading = re.fullmatch(r"Illustrations?", text.lstrip("*†‡ "), re.I)
        if heading and not note_started:
            illustration = True
        elif not note_started and (line["size"] >= 11 or EXPLANATION.match(text.lstrip("*†‡ ")) or PROVISO.match(text)):
            illustration = False
        if illustration and not note_started and line["size"] > 9.1:
            body.append(dict(line, illustration_heading=bool(heading), illustration=True))
        elif line["size"] <= 9.1 or note_started:
            notes.append(text)
        else:
            body.append(line)
    return body, ([dict(page=pdf_page, kind="footnote", text="\n".join(notes))] if notes else []), illustration


def container_id(parent_id, kind, label):
    return f"{parent_id}/{kind}{label.casefold()}"


def attach_constitution_repeal_notes(units, notes):
    """Attach explicit note citations to matching printed repeal markers."""
    articles = {unit["label"]: unit for unit in units if unit["kind"] == "art"}
    pattern = re.compile(r"\b(?:repealed Article (\d+[a-z]*)|Article (\d+[a-z]*) (?:has been |was )repealed)\b", re.I)
    for note in notes:
        for match in pattern.finditer(" ".join(note["text"].split())):
            label = (match[1] or match[2]).lower()
            unit = articles.get(label)
            if unit and unit["status"] == "repealed":
                reading = dict(page=note["page"], quote=match[0], source=note["kind"])
                evidence = unit.setdefault("status_notes", [])
                if reading not in evidence:
                    evidence.append(reading)


def parse_document(entry):
    doc = entry["id"]
    start, schedules_start, end = WINDOWS[doc]
    rules = PARSE_OVERRIDES.get(doc, {})
    overrides = {rule["page"]: (kind, rule) for kind, rule in rules.items()}
    selected_extracts = rules.get("selected_extracts", {}).get("unit")
    extracts = load(PARSED / "text" / (doc + ".json"))
    toc = contents(extracts, start)
    expected = {row["label"]: row for row in toc}
    assert len(toc) == len(expected), f"{doc}: duplicate entries in contents"
    root = node(doc, doc, "document", 1, entry["title"])
    units = [root]
    containers = []
    notes = []
    found = []
    schedule = None
    subdivision_stack = []
    section = None
    illustration_unit = None
    placeholder = False
    current = None
    editorial_bracket = False
    ancillary = None
    ancillary_resume = None
    ancillary_counts = Counter()
    inline_markers = set()
    definition = None
    previous = ""
    with pymupdf.open(RAW / (doc + ".pdf")) as pdf:
        pages = {}
        margins = {}
        illustration = False
        for page_number in range(start, end):
            visible = list(visible_lines(pdf[page_number - 1]))
            rule_kind, rule = overrides.get(page_number, (None, {}))
            if rule_kind == "continued_footnote":
                notes.append(dict(page=page_number, kind="footnote",
                                  text="\n".join(line["text"] for line in visible if line["size"] < rule["font_below"])))
                continue
            lines, page_notes, illustration = running_text(visible, page_number, doc, illustration)
            notes.extend(page_notes)
            pages[page_number] = lines
            if lines:
                margins[page_number] = min(line["x"] for line in lines if not line.get("illustration")) if any(
                    not line.get("illustration") for line in lines) else min(line["x"] for line in lines)
        # Continuation pages can omit the left margin entirely. Estimate it from
        # nearby pages with the same parity and accept a locally observed smaller margin.
        for page_number, lines in pages.items():
            if not lines:
                continue
            nearby = [round(margins[p]) for p in range(page_number - 8, page_number + 9, 2) if p in margins]
            left = min(margins[page_number], Counter(nearby).most_common(1)[0][0])
            rule_kind, rule = overrides.get(page_number, (None, {}))
            if rule_kind == "continued_table_header":
                lines = lines[rule["skip_lines"]:]
            for line in lines:
                text = line["text"]
                clean = text.lstrip("*†‡ ")
                before, previous = previous, clean
                if line.get("illustration"):
                    if line["illustration_heading"] and section and not placeholder:
                        key = (section["id"], "illustration")
                        ancillary_counts[key] += 1
                        label = str(ancillary_counts[key])
                        illustration_unit = node(f"{section['id']}/illustration{label}", label,
                                                 "illustration", page_number, text, section["id"])
                        units.append(illustration_unit)
                    if illustration_unit:
                        add_line(illustration_unit, text, page_number)
                    previous = before
                    continue
                if illustration_unit:
                    illustration_unit = None
                    current = section
                    # The enacted text resumes after the example.
                    before = ""
                if section is None and re.match(r"^\[PART\s", clean, re.I):
                    editorial_bracket = True
                if editorial_bracket:
                    editorial_bracket = not clean.endswith("]")
                    continue
                if current and current["status"] != "in_force" and not placeholder:
                    closed = current
                    subdivision_stack = [item for item in subdivision_stack if item[1] is not closed]
                    if definition is closed:
                        definition = None
                    current = next((unit for unit in reversed(units) if unit["id"] == closed["parent"]), None)
                    if section is closed:
                        section = None
                match = SCHEDULE.fullmatch(text)
                if page_number >= schedules_start and match:
                    label = str(ORDINALS.index(match[1].lower()) + 1)
                    schedule = node(f"{doc}/schedule{label}", label, "schedule", page_number, text, doc)
                    units.append(schedule)
                    section = current = schedule
                    ancillary = None
                    containers = []
                    subdivision_stack = []
                    definition = None
                    placeholder = False
                    continue
                if schedule and doc == "act265" and schedule["label"] == "2":
                    add_line(schedule, text, page_number)
                    continue
                match = HEADING.fullmatch(clean)
                if match and (page_number < schedules_start or schedule) and (
                    match[2].isupper() or re.fullmatch(r"\d+[a-z]?", match[2]) or line["bold"]
                    or re.fullmatch(r"[IVXLCDM]+[a-z]?", match[2])
                ):
                    kinds = {"part": 0, "chapter": 1, "division": 2, "list": 2}
                    kind, label = match[1].lower(), match[2]
                    while containers and kinds[containers[-1]["kind"]] >= kinds[kind]:
                        containers.pop()
                    parent = containers[-1] if containers else schedule or root
                    current = node(container_id(parent["id"], kind, label), label, kind, page_number, text, parent["id"])
                    units.append(current)
                    containers.append(current)
                    section = None
                    ancillary = None
                    subdivision_stack = []
                    definition = None
                    placeholder = False
                    remainder = re.split(DASH, clean, maxsplit=1)
                    if len(remainder) == 2 and STATUS.match(remainder[1]):
                        mark_placeholder(current, remainder[1], text, page_number)
                    else:
                        add_line(current, text, page_number)
                    continue
                number = NUMBER.match(clean)
                number_range = NUMBER_RANGE.match(clean)
                if number_range and STATUS.match(clean[number_range.end():]):
                    parent = containers[-1] if containers else schedule or root
                    prefix = "item" if schedule else "art" if doc == "const" else "s"
                    for label in expand_range(*number_range.groups()):
                        identifier = f"{parent['id'] if schedule else doc}/{prefix}{label}"
                        section = current = node(identifier, label, prefix, page_number,
                                                 expected.get(label, {}).get("heading", ""), parent["id"])
                        units.append(current)
                        add_line(current, text, page_number)
                        mark_placeholder(current, clean[number_range.end():], text, page_number)
                        if not schedule and label in expected:
                            found.append(label)
                    subdivision_stack = []
                    ancillary = None
                    definition = None
                    placeholder = True
                    continue
                table_item = (re.match(r"^(\d+[a-z]?)\s+\S", clean, re.I)
                              if schedule and schedule["id"] == selected_extracts else None)
                body_number = number and line["number_bold"] and page_number < schedules_start
                schedule_number = schedule and ((number and line["x"] - left < 30) or
                                               (table_item and line["x"] - left < 32))
                if rule_kind == "small_print" and line["size"] < rule["font_below"]:
                    continue
                if body_number or schedule_number:
                    match = number or table_item
                    label = match[1].lower()
                    parent = containers[-1] if containers else schedule or root
                    if body_number:
                        prefix = "art" if doc == "const" else "s"
                        heading = expected.get(label, {}).get("heading", "")
                        if label in expected:
                            found.append(label)
                        elif doc != "act574" or label not in PENAL_OMISSIONS:
                            raise ValueError(f"{doc} p. {page_number}: unexpected {text}")
                        identifier = f"{doc}/{prefix}{label}"
                    else:
                        prefix, heading = "item", ""
                        identifier = f"{parent['id']}/{prefix}{label}"
                    section = current = node(identifier, label, prefix, page_number, heading, parent["id"])
                    units.append(section)
                    ancillary = None
                    subdivision_stack = []
                    definition = None
                    placeholder = False
                    remainder = clean[match.end():].strip()
                    if table_item and not number:
                        remainder = re.sub(r"^\d+[a-z]?\s+", "", clean, flags=re.I)
                    status = STATUS.match(remainder)
                    if status:
                        add_line(section, remainder, page_number)
                        mark_placeholder(section, remainder, text, page_number)
                        placeholder = True
                        continue
                    if MARKER.match(remainder):
                        text = clean = remainder
                        before = ""
                    else:
                        add_line(section, text, page_number)
                        continue
                if current is None or placeholder:
                    continue
                if re.match(r"^\[(?:Articles?|Sections?|Subsections?|Clauses?|Paragraphs?)\b", clean, re.I):
                    if current["kind"] not in {"document"}:
                        add_line(current, text, page_number)
                    continue
                if section and (PROVISO.match(clean) or (expl := EXPLANATION.match(clean))):
                    is_proviso = bool(PROVISO.match(clean))
                    kind = "proviso" if is_proviso else expl[1].lower()
                    prefix = {"proviso": "proviso", "explanation": "expl", "exception": "exception"}[kind]
                    depth = 1
                    parent = section
                    ancillary_resume = next((item for item in subdivision_stack if item[2] == 2), None)
                    if is_proviso and ancillary and ancillary["kind"] == "exception":
                        parent = ancillary
                    elif (is_proviso and ancillary_resume and before.endswith(":")
                            and ancillary_resume[1]["id"] in inline_markers):
                        parent = ancillary_resume[1]
                    elif is_proviso:
                        numeric = next((unit for _, unit, level in subdivision_stack if level == 1), None)
                        if numeric:
                            parent = numeric
                            depth = 1
                    if kind == "explanation" and ancillary:
                        if ancillary["kind"] == "exception":
                            parent = ancillary
                        elif ancillary["kind"] in {"explanation", "proviso"} and "/exception" in ancillary["parent"]:
                            parent = next(unit for unit in reversed(units) if unit["id"] == ancillary["parent"])
                    subdivision_stack = [item for item in subdivision_stack if item[2] <= depth]
                    key = (parent["id"], prefix)
                    ancillary_counts[key] += 1
                    if kind == "explanation":
                        ordinal = expl[2] or str(ancillary_counts[key])
                    else:
                        ordinal = str(ancillary_counts[key])
                    ancillary = current = node(f"{parent['id']}/{prefix}{ordinal}", ordinal, kind,
                                                page_number, parent=parent["id"])
                    units.append(current)
                    add_line(current, text, page_number)
                    continue
                if section and re.search(r"interpretation|definitions", section["heading"], re.I):
                    term = DEF_START.match(clean)
                    if term:
                        parent = next((u for _, u, depth in subdivision_stack if depth == 1), section)
                        slug = re.sub(r"[^a-z0-9]+", "-", term[1].lower()).strip("-")
                        if slug:
                            if term[1] == "act":
                                slug = "act-lowercase"
                            definition = current = node(f"{parent['id']}/def-{slug}", term[1],
                                                        "definition", page_number, parent=parent["id"])
                            units.append(current)
                            subdivision_stack = [item for item in subdivision_stack if item[2] == 1]
                            add_line(current, text, page_number)
                            remainder = clean[term.end():].lstrip()
                            if STATUS.match(remainder):
                                mark_placeholder(current, remainder, text, page_number)
                            continue
                marker_range = MARKER_RANGE.match(clean)
                if marker_range and STATUS.match(clean[marker_range.end():]) and section:
                    depth = 1 if marker_range[1].isdigit() else 2
                    while subdivision_stack and subdivision_stack[-1][2] >= depth:
                        subdivision_stack.pop()
                    parent = subdivision_stack[-1][1] if subdivision_stack else section
                    kind = ("clause" if doc == "const" and not schedule else "subsection") if depth == 1 else "paragraph"
                    for label in expand_range(*marker_range.groups()):
                        if subdivision_stack and parent["label"] != label and re.match(
                            rf"^\({re.escape(label)}\)\s+\({re.escape(label)}\)", clean
                        ):
                            clean = clean[marker.end():].strip()
                            marker = MARKER.match(clean)
                            next(marker_positions)
                        current = node(f"{parent['id']}/{label}", label, kind, page_number, parent=parent["id"])
                        units.append(current)
                        add_line(current, text, page_number)
                        mark_placeholder(current, clean[marker_range.end():], text, page_number)
                    continue
                marker = MARKER.match(clean)
                boundary = (not before or LIST_END.search(before) or before.endswith(("]", "!”", "?”"))
                            or before.isdecimal())  # A fraction denominator can end an item.
                # A list marker on a continuation line belongs to a citation when the previous
                # line leaves that citation open. A real marker starts at its own indent.
                if marker and section and boundary and not CITATION_TAIL.search(before):
                    marker_positions = iter(line["marker_x"])
                    inline = False
                    while marker:
                        indent = next(marker_positions) - left
                        label = marker[1]
                        if label[0].isdigit():
                            definition = None
                            ancillary = None
                            depth = 1
                            kind = "subsection" if doc != "const" or schedule else "clause"
                            label = label.lower()
                        else:
                            alphas = [item for item in subdivision_stack if item[2] >= 2]
                            sibling = next((item for item in reversed(alphas) if abs(indent - item[0]) <= 9), None)
                            outer = next((item for item in reversed(alphas) if indent > item[0] + 9), None)
                            depth = sibling[2] if sibling else outer[2] + 1 if outer else 2
                            if (label == "i" and alphas and alphas[-1][1]["id"] in inline_markers
                                    and before.endswith(("—", "–", ":"))):
                                depth = alphas[-1][2] + 1
                            kind = "subparagraph" if depth >= 3 else "paragraph"
                        while subdivision_stack and subdivision_stack[-1][2] >= depth:
                            subdivision_stack.pop()
                        parent = subdivision_stack[-1][1] if subdivision_stack else section
                        if ancillary and depth == 2:
                            if (ancillary["kind"] == "proviso" and ancillary_resume
                                    and label > ancillary_resume[1]["label"]
                                    and (abs(indent - ancillary_resume[0]) <= 9
                                         or before.endswith(".") and ancillary["parent"] == ancillary_resume[1]["id"])):
                                ancillary = None
                            else:
                                parent = ancillary
                        if definition and depth == 2 and (not subdivision_stack or subdivision_stack[-1][2] == 1):
                            parent = definition
                        if subdivision_stack and parent["label"] != label and re.match(
                            rf"^\({re.escape(label)}\)\s+\({re.escape(label)}\)", clean
                        ):
                            clean = clean[marker.end():].strip()
                            marker = MARKER.match(clean)
                            next(marker_positions)
                        current = node(f"{parent['id']}/{label}", label, kind, page_number, parent=parent["id"])
                        units.append(current)
                        subdivision_stack.append((indent, current, depth))
                        if inline:
                            inline_markers.add(current["id"])
                        inline = True
                        clean = clean[marker.end():].strip()
                        marker = MARKER.match(clean)
                    add_line(current, clean, page_number)
                elif not marker and line["bold"] and current["kind"] not in {"part", "chapter", "division", "list"} and text != "Provided that—":
                    # A title between subdivisions does not end or extend the body sentence.
                    previous = before
                    continue
                else:
                    add_line(current, text, page_number)
    expected_order = [row["label"] for row in toc]
    if found != expected_order:
        raise ValueError(f"{doc}: contents/body mismatch: {Counter(expected_order) - Counter(found)} missing,"
                         f" {Counter(found) - Counter(expected_order)} extra, or out of order")
    for unit in units:
        if unit["kind"] == "schedule" and len(unit["lines"]) == 1 and STATUS.match(unit["lines"][0]["text"]):
            line = unit["lines"][0]
            mark_placeholder(unit, line["text"], line["text"], line["page"])
    assert not schedule or doc in {"const", "act388", "act265"}
    for unit in units:
        if not unit["status_evidence"] and unit["kind"] in {"art", "s"}:
            row = expected.get(unit["label"])
            if row and (m := re.search(r"\b(Deleted|Repealed|Omitted)\)", row["heading"], re.I)):
                unit["status"] = m[1].lower()
                unit["status_evidence"] = dict(page=row["page"], quote=row["heading"], source="contents")
    duplicate_ids = [identifier for identifier, count in Counter(unit["id"] for unit in units).items() if count > 1]
    if duplicate_ids:
        raise ValueError(f"{doc}: duplicate provision IDs: {duplicate_ids}")
    if doc == "const":
        attach_constitution_repeal_notes(units, notes)
    return dict(**entry, contents=toc, units=units, notes=notes)


def spot_checks(documents):
    options = [(document, unit) for document in documents for unit in document["units"]
               if unit["kind"] in {"s", "art"} and unit["status"] == "in_force"]
    output = []
    for document, unit in random.Random(136388).sample(options, 10):
        extracts = load(PARSED / "text" / (document["id"] + ".json"))
        page = extracts[unit["page"] - 1]["layout"]
        label = unit["label"]
        match = re.search(rf"^.*?\b{label}\.(?=\s|$).*$", page, re.I | re.M)
        if match:
            excerpt = "\n".join(page[match.start():].splitlines()[:9])
        else:
            excerpt = page
        parsed = []
        for candidate in document["units"]:
            if candidate["id"] != unit["id"] and not candidate["id"].startswith(unit["id"] + "/"):
                continue
            for index, line in enumerate(candidate["lines"]):
                if line["page"] != unit["page"]:
                    continue
                marker = ""
                if index == 0 and candidate["kind"] in {"clause", "subsection", "paragraph", "subparagraph"}:
                    marker = f"({candidate['label']}) "
                parsed.append(marker + line["text"])
        output.append(f"{unit['id']} | PDF page {unit['page']} | {unit['heading']}\n"
                      + "PARSED\n" + "\n".join(parsed[:9]) + "\nPDF (Poppler layout)\n" + excerpt)
    text = "\n\n".join(output) + "\n"
    RESULTS.mkdir(parents=True, exist_ok=True)
    (RESULTS / "section-spot-checks.txt").write_text(text, encoding="utf-8")
    print("Wrote local section spot checks to .local/results/section-spot-checks.txt")


def main():
    documents = []
    for entry in load(PARSED / "extraction.json"):
        document = parse_document(entry)
        units = document["units"]
        kinds = Counter(unit["kind"] for unit in units)
        subdivisions = sum(kinds[kind] for kind in ("subsection", "clause", "paragraph", "subparagraph", "item"))
        print(f"{entry['id']}: {kinds['art'] + kinds['s']} sections/articles, {subdivisions} subdivisions,"
              f" {kinds['part']} parts, {kinds['schedule']} schedules, {len(document['notes'])} note records,"
              f" statuses {dict(sorted(Counter(unit['status'] for unit in units).items()))}", flush=True)
        dump(PARSED / "structure" / f"{entry['id']}.json", document)
        documents.append(document)
    print("Stage 3: 10 fixed-seed section spot checks")
    spot_checks(documents)


if __name__ == "__main__":
    main()

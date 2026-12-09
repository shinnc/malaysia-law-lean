"""Extract statutory references and resolve them within the frozen AGC corpus."""

import hashlib
import json
import random
import re
from bisect import bisect_right
from collections import Counter, defaultdict
from itertools import accumulate

from common import PARSED, RESULTS, ROOT, dump, load
from parse import ORDINALS

NUMBER = r"\d+[a-z]{0,4}"
PARENS = r"\(\s*(?:\d+[ \t]*[a-z]{0,3}|[a-z]{1,5})\s*\)"
TOP = rf"{NUMBER}(?:\s*{PARENS})*"
LOCAL = rf"{PARENS}(?:\s*{PARENS})*"
SEPARATOR = r"\s*(?:,\s*(?:(?:and|or)\s+)?|(?:and|or|to|through)\s+|[–—-]\s*)"
LEVELS = ("article", "section", "subsection", "clause", "subparagraph", "paragraph", "item")
LEVEL = "|".join(level + "s?" for level in LEVELS)
DESIGNATION = rf"(?:{TOP}|{LOCAL})"
def numbered_atoms(repeat_keywords):
    return "(?:" + "|".join(
        rf"\b{level}s?\s+(?:{TOP}(?:{SEPARATOR}(?:{repeat_keywords(level, TOP)}{TOP}|{DESIGNATION}))*"
        rf"|{LOCAL}(?:{SEPARATOR}{repeat_keywords(level, LOCAL)}{LOCAL})*)"
        for level in LEVELS
    ) + ")"


ATOM = numbered_atoms(lambda level, _: rf"(?:{level}s?\s+)?")
SCOPE_ATOM = numbered_atoms(lambda level, _: "" if level in {"article", "clause"} else rf"(?:{level}s?\s+)?")

ORDINAL = "|".join(ORDINALS)
SCHEDULE = rf"(?:the\s+)?(?:{ORDINAL})\s+Schedule\b"
THIS = r"this\s+(?:Act|Code|Constitution|article|section|clause|subsection|paragraph|Schedule|Part|Chapter|Division)\b"
THAT = r"(?:that|such|the\s+said)\s+(?:Act|Code|Constitution|article|section|clause|subsection|paragraph|Schedule|Part|Chapter|Division)\b"
SAID = r"(?:(?:the\s+)?(?:said|aforesaid)\s+)"
ACT_ID = r"Act\s+(?:No\.\s*)?(?:A\d+|\d+(?:/\d{4})?)(?:\s+of\s+\d{4})?(?![\w/])"
ACT_TITLE = (
    r"(?:[A-Z][\w’'-]*[,–-]?\s+(?:(?:and|of|the|in)\s+)*){1,24}"
    r"(?:\((?:[A-Z][\w’'-]*\s*){1,5}\)\s+)?"
    r"(?:Act|Acts|Ordinance|Enactment|Regulations|Rules|Order)\s+(?:18|19|20)\d{2}"
    r"(?:\s+and\s+(?:18|19|20)\d{2})?"
)
OTHER_DOCUMENT = (
    r"(?i:(?:(?:the\s+)?(?:Federal\s+Constitution|Penal\s+Code)|the\s+Constitution(?:\s+of\s+(?:the\s+Federation\s+of\s+)?Malaysia)?)\b"
    r"(?!\s+of\s+(?:the|a|any|that|each|every)\s+States?\b))"
)
INSTRUMENT_TYPE = r"(?:Code|Agreement|Act|Order|Ordinance)"
NAMED_INSTRUMENT = (
    rf"(?i:the\s+)(?:(?:[A-Z][\w’'-]*\s+(?:(?:and|of|the|in|for)\s+)*){{1,24}}"
    rf"|(?i:said|aforesaid)\s+){INSTRUMENT_TYPE}\b(?:\s*\[Act\s+[A-Z]?\d+\])?"
)
DOCUMENT = rf"(?:(?i:the\s+)?[*†‡]?{ACT_TITLE}(?:\s*\[\s*(?i:{ACT_ID})\s*\])?|(?i:{ACT_ID})|{OTHER_DOCUMENT}|{NAMED_INSTRUMENT})"
QUALIFIED_SCHEDULE = rf"(?i:{SCHEDULE})(?:\s+(?i:to|of)\s+{DOCUMENT})?"
CONTAINER_LABEL = r"\b(?-i:[IVXLCDM]+[A-Za-z]?|\d+[A-Za-z]?)\b"
CONTAINER = rf"(?:Parts?|Chapters?|Divisions?)\s+{CONTAINER_LABEL}(?:{SEPARATOR}{CONTAINER_LABEL})*"
NAMED_LIST = r"(?:the\s+)?(?:Supplement to\s+(?:the\s+)?)?(?:Federal|State|Concurrent)\s+List\b(?: for States of Sabah and Sarawak)?"
SCHEDULE_ALIAS = rf"(?:the\s+)?(?:{ORDINAL})(?=\s+or\s+to\s+the\s+(?:{ORDINAL})\b)"
SCHEDULE_CHAIN = rf"(?:the\s+)?(?:{ORDINAL})(?:\s+(?:and|or)\s+(?:the\s+)?(?:{ORDINAL}))+\s+Schedules?\b"
APPLIED_ACT = r"the applied Act\b"
SCOPE = rf"{QUALIFIED_SCHEDULE}|(?i:{THIS}|{SAID}?{CONTAINER}|{THAT}|{NAMED_LIST}|{APPLIED_ACT}|{SCHEDULE_ALIAS})|{DOCUMENT}"
SCOPE_JOIN = r"\s*(?:,\s*as the case may be,|\s+respectively)?\s+(?:of|in)\s+"
REFERENCES = re.compile(
    rf"(?P<provision>(?i:{SAID}?{ATOM})(?:(?i:{SCOPE_JOIN})(?:(?i:{SCOPE_ATOM})|{SCOPE}))*(?:\s+(?i:thereof)\b)?)"
    rf"|(?P<container>(?i:{SAID}?{CONTAINER})(?:(?i:{SCOPE_JOIN})(?:{SCOPE}))*)"
    rf"|(?P<named_list>(?i:{NAMED_LIST}))"
    rf"|(?P<schedule>{QUALIFIED_SCHEDULE}|(?i:{SCHEDULE_CHAIN}))"
    rf"|(?P<this>(?i:{THIS}))"
    rf"|(?P<document>{DOCUMENT})"
)
CITATION = re.compile(rf"(?i:({LEVEL})\s+(.+))\Z")
DESIGNATOR = re.compile(rf"{DESIGNATION}", re.I)
REFERENCE_CONTEXT = load(ROOT / "data/reference-context.json")
RANGE = re.compile(r"\b(?:to|through)\b|[–—-]", re.I)
SPLIT_SCOPE = re.compile(rf"(?i:{SCOPE_JOIN})(?=(?i:{SCOPE_ATOM}|(?:the\s+)?(?:{ORDINAL})$)|{SCOPE})")
PAREN_VALUES = re.compile(r"\(\s*((?:\d+[ \t]*[a-z]{0,3}|[a-z]{1,5}))\s*\)", re.I)
ACT_NUMBER = re.compile(rf"\b({ACT_ID})\b", re.I)
EXPLICIT_REPEAL = re.compile(r"\b(?:repealed|deleted|omitted)\s+$", re.I)
HISTORICAL = re.compile(r"\b(?:as\s+(?:it\s+was|in\s+force|in\s+operation)|before\s+(?:the\s+)?(?:commencement|repeal)|formerly)\b", re.I)
KINDS = {
    "article": "art", "section": "s", "subsection": "subsection", "clause": "clause",
    "paragraph": "paragraph", "subparagraph": "subparagraph", "item": "item",
}
KINDS.update({key + "s": value for key, value in list(KINDS.items())})


def folded(text):
    return " ".join(text.casefold().split())


def title_key(text):
    return re.sub(r"[^\w]+", " ", folded(text)).strip()


def quoted_text(unit):
    strings = [line["text"] for line in unit["lines"]]
    endpoints = [0, *accumulate(len(string) + 1 for string in strings)]
    return " ".join(strings), endpoints


class Catalog:
    def __init__(self, documents):
        self.docs = {doc["id"]: doc for doc in documents}
        self.titles = {title_key(doc["title"]): doc["id"] for doc in documents}
        self.titles.update({title: "const" for title in (
            "constitution", "constitution of malaysia", "constitution of the federation of malaysia"
        )})
        self.units = defaultdict(list)
        self.children = defaultdict(list)
        for doc in documents:
            for unit in doc["units"]:
                self.units[unit["id"]].append(unit)
                self.children[unit["parent"]].append(unit)

    def document_name(self, quote):
        name = re.sub(r"^the\s+", "", quote.lstrip("*†‡ "), flags=re.I)
        name = re.sub(r"\s*\[[^\]]+\]$", "", name)
        by_title = self.titles.get(title_key(name))
        if by_title:
            return by_title
        numbers = list(ACT_NUMBER.finditer(quote))
        if not numbers:
            return None
        number = numbers[-1][1]
        if re.search(r"\bno\.|\bof\b|/", number, re.I):
            return None
        doc_id = re.sub(r"\s+", "", number).lower()
        return doc_id if doc_id in self.docs else None

    def ancestry(self, unit):
        while unit:
            yield unit
            parents = self.units.get(unit["parent"], [])
            unit = parents[0] if len(parents) == 1 else None

    def classify(self, target):
        units = self.units.get(target, [])
        if not units:
            for index in range(len(target.split("/")) - 1, 1, -1):
                ancestor_id = "/".join(target.split("/")[:index])
                ancestors = self.units.get(ancestor_id, [])
                if len(ancestors) == 1 and ancestors[0]["status"] != "in_force":
                    unit = ancestors[0]
                    return "inactive", f"{unit['id']} printed as {unit['status']}", unit
            return "absent", "designation absent from parsed reprint", None
        if len(units) > 1:
            return "ambiguous_target", "more than one parsed provision carries the designation", None
        for parent in self.ancestry(units[0]):
            if parent["status"] != "in_force":
                return "inactive", f"{parent['id']} printed as {parent['status']}", parent
        return "resolved", None, units[0]


def schedule_id(doc, quote):
    match = re.search(rf"\b({ORDINAL})\s+Schedule\b", quote, re.I)
    return f"{doc}/schedule{ORDINALS.index(match[1].lower()) + 1}"


def doc_scope(catalog, expression, doc_id, site, previous):
    if re.fullmatch(THAT, expression, re.I):
        kind = folded(expression).split()[-1]
        for target in reversed(previous):
            for unit in catalog.ancestry(catalog.units[target][0]):
                if unit["kind"] == kind:
                    return unit["id"], None, None
        return None, "context_not_supported", "requires an antecedent"
    if re.fullmatch(THIS, expression, re.I):
        kind = folded(expression).split()[-1]
        among = {"act": "document", "code": "document", "constitution": "document",
                 "section": "s", "article": "art", "schedule": "schedule", "clause": "clause",
                 "subsection": "subsection", "paragraph": "paragraph", "part": "part",
                 "chapter": "chapter", "division": "division"}
        for unit in catalog.ancestry(site):
            if unit["kind"] == among[kind] or kind in {"section", "paragraph"} and unit["kind"] == "item":
                return unit["id"], None, None
        return None, "context_not_supported", f"no enclosing {kind}"
    if re.fullmatch(rf"(?:the\s+)?({ORDINAL})", expression, re.I):
        return f"{doc_id}/schedule{ORDINALS.index(folded(expression).split()[-1]) + 1}", None, None
    if re.fullmatch(QUALIFIED_SCHEDULE, expression):
        instrument = re.fullmatch(rf"(?i:({SCHEDULE})\s+(?:to|of)\s+)({DOCUMENT})", expression)
        if instrument:
            target_doc = catalog.document_name(instrument[2])
            if not target_doc:
                return None, "out_of_corpus", f"schedule belongs to {instrument[2]}"
            doc_id = target_doc
        return schedule_id(doc_id, expression), None, None
    if re.fullmatch(APPLIED_ACT, expression, re.I):
        rule = REFERENCE_CONTEXT.get(doc_id, {}).get("applied_act")
        if rule and site["id"].startswith(rule["unit"] + "/"):
            return rule["target_document"], None, None
        return None, "context_not_supported", "applied Act requires a definition in the source"
    if re.fullmatch(NAMED_LIST, expression, re.I):
        name = re.search(r"(federal|state|concurrent)\s+list", expression, re.I)[1].lower()
        if doc_id == "const":
            label = {"federal": "i", "state": "ii", "concurrent": "iii"}[name]
            return "const/schedule9/list" + label + ("a" if "supplement" in folded(expression) else ""), None, None
        return None, "context_not_supported", "named list outside the Constitution"
    instrument = catalog.document_name(expression)
    if instrument:
        return instrument, None, None
    return None, "out_of_corpus", f"instrument outside the pilot: {expression}"


def local_base(catalog, site, kind, labels):
    first = labels[0]
    ancestry = list(catalog.ancestry(site))
    if kind == "paragraph" and not first[0].isdigit():
        proviso = next((unit for unit in ancestry if unit["kind"] == "proviso"), None)
        if proviso and proviso["id"] + "/" + first in catalog.units:
            return proviso["id"]
        definition = next((unit for unit in ancestry if unit["kind"] == "definition"), None)
        if definition:
            return definition["id"]
    root = next((unit for unit in ancestry if unit["kind"] in {"art", "s", "item"}), None)
    if not root:
        return None
    if first[0].isdigit() or kind in {"subsection", "clause"}:
        return root["id"]
    local_kinds = {"subsection", "clause"}
    if kind == "subparagraph" and len(labels) == 1:
        local_kinds.add("paragraph")
    enclosing = next((unit["id"] for unit in ancestry if unit["kind"] in local_kinds), None)
    if enclosing:
        return enclosing
    if kind == "paragraph" and any(unit["kind"] == "explanation" for unit in ancestry):
        candidates = [unit["id"] for unit in catalog.children[root["id"]]
                      if unit["kind"] in {"subsection", "clause"}
                      and unit["id"] + "/" + first in catalog.units]
        if len(candidates) == 1:
            return candidates[0]
    return root["id"]


def designation(match):
    raw = match[0]
    labels = [re.sub(r"\s+", "", label).lower() for label in PAREN_VALUES.findall(raw)]
    if not raw.startswith("("):
        labels.insert(0, re.match(NUMBER, raw, re.I)[0].lower())
    return labels


def ordinal_key(label):
    match = re.fullmatch(r"(\d+)([a-z]*)", label, re.I)
    return (int(match[1]), match[2].casefold()) if match else (0, label.casefold())


def list_paths(catalog, base, prefix, text):
    hits = list(DESIGNATOR.finditer(text))
    paths = []
    previous = []
    for index, match in enumerate(hits):
        labels = designation(match)
        if index and match[0].startswith("(") and len(labels) < len(previous):
            labels = previous[:-len(labels)] + labels
        previous = labels
        path = base + "/" + prefix + "/".join(labels)
        if index and RANGE.search(text[hits[index - 1].end():match.start()]):
            before = paths[-1].rsplit("/", 1)[-1]
            after = path.rsplit("/", 1)[-1]
            parent = path.rsplit("/", 1)[0]
            if parent == paths[-1].rsplit("/", 1)[0]:
                if prefix and parent in catalog.docs:
                    siblings = (unit for unit in catalog.docs[parent]["units"] if unit["kind"] == prefix)
                else:
                    siblings = catalog.children[parent]
                left = ordinal_key(before.removeprefix(prefix))
                right = ordinal_key(after.removeprefix(prefix))
                paths.extend(child["id"] for child in sorted(siblings, key=lambda u: ordinal_key(u["label"]))
                             if left < ordinal_key(child["label"]) < right and child["status"] == "in_force")
        paths.append(path)
    return list(dict.fromkeys(paths))


def antecedent_base(catalog, previous, kind, first):
    if not previous:
        return None
    desired = {"art", "s", "item"} if first[0].isdigit() else {
        "art", "s", "item", "subsection", "clause", "definition"
    }
    return next((unit["id"] for unit in catalog.ancestry(catalog.units[previous[-1]][0])
                 if unit["kind"] in desired and unit["kind"] != kind), None)


def evaluate(catalog, quote, site, doc, previous, fronted, schedule_context=None, containers=()):
    if re.fullmatch(DOCUMENT, quote):
        target, error, reason = doc_scope(catalog, quote, doc, site, previous)
        return "act", [target], error, reason
    said = re.match(SAID, quote, re.I)
    thereof = re.search(r"\s+thereof$", quote, re.I)
    if said:
        quote = quote[said.end():]
    if thereof:
        quote = re.sub(r"\s+thereof$", "", quote, flags=re.I)
    if re.fullmatch(SCHEDULE_CHAIN, quote, re.I):
        return "schedule", [f"{doc}/schedule{ORDINALS.index(name.lower()) + 1}"
                            for name in re.findall(rf"\b({ORDINAL})\b", quote, re.I)], None, None
    schedule = re.fullmatch(rf"(?i:({SCHEDULE})\s+(?:to|of)\s+)({DOCUMENT})", quote)
    if schedule:
        instrument = catalog.document_name(schedule[2])
        if instrument:
            return "schedule", [schedule_id(instrument, schedule[1])], None, None
        return "schedule", [None], "out_of_corpus", f"schedule belongs to {schedule[2]}"
    qualified = [*re.finditer(QUALIFIED_SCHEDULE, quote), *re.finditer(DOCUMENT, quote)]
    splits = [match.span() for match in SPLIT_SCOPE.finditer(quote)
              if not any(schedule.start() < match.start() < schedule.end() for schedule in qualified)]
    pieces = [quote[left:right] for left, right in zip(
        [0, *(end for _, end in splits)], [*(start for start, _ in splits), len(quote)]
    )]
    if len(pieces) == 1 and not (CITATION.fullmatch(pieces[0]) or re.fullmatch(CONTAINER, quote, re.I)):
        target, error, reason = doc_scope(catalog, quote, doc, site, previous)
        kind = "this" if re.fullmatch(THIS, quote, re.I) else (
            "schedule" if re.fullmatch(SCHEDULE, quote, re.I) else
            "list_container" if re.fullmatch(NAMED_LIST, quote, re.I) else "act"
        )
        return kind, [target], error, reason

    base = None
    for index, piece in reversed(list(enumerate(pieces))):
        piece_said = re.match(SAID, piece, re.I)
        container = piece[piece_said.end():] if piece_said else piece
        if re.fullmatch(CONTAINER, container, re.I):
            keyword, designators = container.split(maxsplit=1)
            kind = keyword.lower().removesuffix("s")
            local_schedule = next((u["id"] for u in catalog.ancestry(site) if u["kind"] == "schedule"), None)
            table = REFERENCE_CONTEXT.get(doc, {}).get("act_provision_table", {}).get("unit")
            scope = base or (local_schedule if local_schedule != table else None) or doc
            paths = []
            for printed_label in re.findall(CONTAINER_LABEL, designators, re.I):
                label = printed_label.lower()
                candidates = [name for name in catalog.units if name.startswith(scope + "/")
                              and name.endswith("/" + kind + label)
                              and ("/schedule" in scope or "/schedule" not in name)]
                if piece_said or (said and index == 0):
                    candidates = list(dict.fromkeys(target for target in reversed([*containers, *previous])
                                 if target.endswith("/" + kind + label) and "/schedule" in target))[:1]
                outer_part = REFERENCE_CONTEXT.get(doc, {}).get("outer_part", {}).get("unit")
                if not candidates and not base and scope == outer_part and kind == "part":
                    candidates = [name for name in catalog.units if name == f"{doc}/part{label}"]
                if len(candidates) == 1:
                    paths.append(candidates[0])
                elif index:
                    return kind, [None], "ambiguous_target", f"no unique {kind} {label} under {scope}"
                else:
                    paths.append(None)
            if index == 0:
                return kind, paths, None, None
            if len(paths) != 1:
                return kind, [None], "ambiguous_target", "multiple containers in scope"
            base = paths[0]
            continue
        match = CITATION.fullmatch(piece)
        if not match:
            base, error, reason = doc_scope(catalog, piece, doc, site, [*containers, *previous])
            if error:
                start = CITATION.fullmatch(pieces[0])
                return KINDS[start[1].lower()] if start else re.sub(SAID, "", pieces[0], flags=re.I).split()[0].lower().removesuffix("s"), [None], error, reason
            continue

        kind = KINDS[match[1].lower()]
        labels = designation(DESIGNATOR.search(match[2]))
        first = labels[0]
        prefix = ""
        if kind == "item" and not base and not any(unit["kind"] == "schedule" for unit in catalog.ancestry(site)):
            return kind, [None], "context_not_supported", "no associated schedule or list for the item"
        if not match[2].startswith("("):
            if doc == "const" and kind in {"s", "subsection"} and not base:
                base = schedule_context
                if not base and not any(u["kind"] == "schedule" for u in catalog.ancestry(site)):
                    return kind, [None], "context_not_supported", "no named Schedule for a Constitution section"
            if base and "/schedule" in base and not re.search("/item", base):
                prefix = "item"
            elif not base and kind != "art":
                schedule = next((unit for unit in catalog.ancestry(site) if unit["kind"] == "schedule"), None)
                table = REFERENCE_CONTEXT.get(doc, {}).get("act_provision_table", {}).get("unit")
                if schedule and not (schedule["id"] == table and kind != "paragraph"):
                    scope = next((unit for unit in catalog.ancestry(site) if unit["kind"] in {"part", "list"}
                                  and unit["id"].startswith(schedule["id"] + "/")), schedule)
                    base, prefix = scope["id"], "item"
                else:
                    base, prefix = doc, "art" if doc == "const" else "s"
            else:
                if not base and kind == "art" and doc != "const":
                    return kind, [None], "context_not_supported", "outside the Constitution without an explicit instrument"
                base = base or doc
                prefix = "art" if base.startswith("const") and kind != "s" else "s"
        else:
            if base is None and index == 0:
                if said:
                    base = next((target.rsplit("/", 1)[0] for target in reversed(previous)
                                 if target.endswith("/" + labels[-1])), None)
                elif thereof:
                    base = antecedent_base(catalog, previous, kind, first)
                elif fronted and kind in {"clause", "subsection", "paragraph"}:
                    base = fronted
                if (said or thereof) and base is None:
                    return kind, [None], "context_not_supported", "no identifiable antecedent"
            base = base or local_base(catalog, site, kind, labels)
        if not base:
            return kind, [None], "context_not_supported", "no enclosing numbered provision"
        scope_unit = catalog.units.get(base, [])
        if prefix in {"s", "art"} and scope_unit and scope_unit[0]["kind"] in {"part", "chapter", "division"}:
            paths = list_paths(catalog, base.split("/")[0], prefix, match[2])
            if any(path not in catalog.units or base not in {u["id"] for u in catalog.ancestry(catalog.units[path][0])}
                   for path in paths):
                return kind, paths, "ambiguous_target", "designation not uniquely identified in the named container"
        else:
            paths = list_paths(catalog, base, prefix, match[2])
        if "/schedule" in base:
            schedule = re.match(r"[^/]+/schedule\d+", base)[0]
            exact = []
            for path in paths:
                if path in catalog.units:
                    exact.append(path)
                    continue
                if scope_unit and scope_unit[0]["kind"] == "list":
                    return kind, [path], "ambiguous_target", "designation absent from the named List"
                suffix = re.sub(r"^/(?:part|list)[^/]+", "", path[len(schedule):])
                if not suffix.startswith("/item"):
                    return kind, [None], "ambiguous_target", "missing designation in the schedule"
                candidates = [name for name in catalog.units
                              if name.startswith(schedule + "/") and name.endswith(suffix)]
                if len(candidates) != 1:
                    return kind, [path], "ambiguous_target", "no unique item in the schedule"
                exact.append(candidates[0])
            paths = exact
        if index and len(paths) != 1:
            return kind, [None], "context_not_supported", "compound reference has multiple parents"
        base = paths[0]
    if len(list(DESIGNATOR.finditer(match[2]))) > 1:
        kind = "range" if RANGE.search(match[2]) else "list"
    return kind, paths, None, None


def editorial_repeal(document, page, quote):
    title = re.sub(r"^(?:the\s+)?[*†‡]?\s*", "", quote, flags=re.I)
    if not re.search(r"\[Act \d+\]$", title, re.I):
        return None
    pattern = re.compile(re.escape(title) + r"\s+has since been repealed\b", re.I)
    for note in document["notes"]:
        if note["page"] == page and note["kind"] == "footnote":
            match = pattern.search(" ".join(note["text"].split()))
            if match:
                return {"page": page, "quote": match[0]}
    return None


def history(catalog, document, site, page, resolution, prefix, suffix, explicit_repeal):
    if resolution not in {"inactive", "absent"}:
        return None
    if explicit_repeal:
        return "The source introduces the citation as repealed, deleted or omitted."
    rules = REFERENCE_CONTEXT.get(document["id"], {})
    order = rules.get("historical_order")
    if HISTORICAL.search(prefix) or order and re.search(order["prefix_pattern"], prefix, re.I):
        return "The source describes earlier law or orders made under it."
    marker = re.match(r"[*†‡]+", suffix)
    footnote = rules.get("historical_footnote")
    if marker and footnote and re.search(footnote["prefix_pattern"], prefix, re.I):
        pattern = re.compile(r"^" + re.escape(marker[0]) + r"\s*This (?:Article|section) has been repealed\b[^\n]*", re.I | re.M)
        for note in document["notes"]:
            if note["page"] == page and (evidence := pattern.search(note["text"])):
                return evidence[0]
    rule = rules.get("historical_part")
    if rule and any(unit["id"] == rule["unit"] for unit in catalog.ancestry(site)):
        return f"PDF p. {rule['page']}: {rule['quote']}"
    return None


def extract(catalog, document):
    references = []
    doc = document["id"]
    antecedents = defaultdict(list)
    containers = []
    rules = REFERENCE_CONTEXT.get(doc, {})
    repeal_table = rules.get("repeal_table", {}).get("unit")
    continuation = rules.get("continuation")
    for site in document["units"]:
        if site["kind"] in {"part", "chapter", "division", "document"}:
            continue
        if site["id"] == repeal_table:
            # These repeal tables cite other instruments across columns.
            continue
        if not site["lines"] or any(unit["status"] != "in_force" for unit in catalog.ancestry(site)):
            continue
        text, endpoints = quoted_text(site)
        owner = next((unit["id"] for unit in catalog.ancestry(site)
                      if unit["kind"] in {"art", "s", "item"}), site["id"])
        previous = antecedents[owner]
        fronted = None
        thereof_base = None
        illustration_instrument = None
        for match in REFERENCES.finditer(text):
            quote = match[0]
            if (site["kind"] == "illustration" and folded(quote) == "this article"
                    and not any(unit["kind"] == "art" for unit in catalog.ancestry(site))):
                continue
            first_line = bisect_right(endpoints, match.start()) - 1
            if site["kind"] == "list" and not re.match(r"^\[(?:Article|Clause)", site["lines"][first_line]["text"], re.I):
                continue
            if site["kind"] == "schedule" and re.fullmatch(
                r"[*†‡]?\s*(?i:" + SCHEDULE + ")", site["lines"][first_line]["text"]
            ):
                continue
            scope_site = site
            if site["kind"] in {"schedule", "list"} and text[:match.start()].rstrip().endswith("["):
                scope_site = document["units"][0]
            carry = None
            if (continuation and site["id"] == continuation["unit"]
                    and re.search(continuation["prefix_pattern"], text[:match.start()], re.I)):
                carry = thereof_base
            schedule_context = None
            inferred_part = None
            if doc == "const" and re.match(r"(?:sub)?sections?\b", quote, re.I):
                sent_start = text.rfind(".", 0, match.start()) + 1
                sent_end = text.find(".", match.end())
                sentence = text[sent_start:sent_end if sent_end >= 0 else None]
                candidates = []
                for scope in REFERENCES.finditer(sentence):
                    if scope.lastgroup not in {"container", "schedule"}:
                        continue
                    _, paths, err, _ = evaluate(catalog, scope[0], scope_site, doc, previous, None, containers=containers)
                    candidates.extend((abs(sent_start + scope.start() - match.start()), path) for path in paths
                                      if not err and path and "/schedule" in path)
                if candidates:
                    schedule_context = min(candidates)[1]
                elif not any(unit["kind"] == "schedule" for unit in catalog.ancestry(scope_site)):
                    inferred_part = next((target for target in reversed(previous)
                                          if "/schedule" in target and catalog.units[target][0]["kind"] == "part"), None)
            kind, targets, error, reason = evaluate(catalog, quote, scope_site, doc, previous, fronted or carry,
                                                   schedule_context, containers)
            if inferred_part and error == "context_not_supported":
                candidate = evaluate(catalog, quote, scope_site, doc, previous, fronted or carry, inferred_part, containers)
                _, paths, problem, _ = candidate
                if not problem and all(path and path.startswith(inferred_part + "/item") for path in paths):
                    kind, targets, error, reason = candidate
            if site["kind"] == "illustration" and not error and kind in {"s", "subsection"}:
                instruments = {target.split("/")[0] for target in targets if target}
                if len(instruments) == 1 and doc not in instruments:
                    illustration_instrument = next(iter(instruments))
                elif illustration_instrument and SPLIT_SCOPE.search(quote) is None:
                    targets = [
                        illustration_instrument + target[len(doc):]
                        if target and target not in catalog.units else target
                        for target in targets
                    ]
            if quote.lower().endswith(" thereof") and not error and len(targets) == 1:
                thereof_base = targets[0].rsplit("/", 1)[0]
            if not error:
                if kind in {"part", "schedule"}:
                    containers.extend(target for target in targets if target in catalog.units)
                previous.extend(target for target in targets if target in catalog.units)
                if len(targets) == 1 and re.search(r"^In\s*$", text[:match.start()], re.I):
                    fronted = targets[0]
            last_line = bisect_right(endpoints, match.end() - 1) - 1
            line, end = site["lines"][first_line], site["lines"][last_line]
            context = text[max(0, match.start() - 105):match.end() + 150]
            for target in dict.fromkeys(targets):
                if not target and not error:
                    resolution, detail, unit = "ambiguous_target", "no unique container in scope", None
                else:
                    resolution, detail, unit = (error, reason, None) if error else catalog.classify(target)
                if (resolution == "absent" and
                    re.match(r"^\s+of\s+(?:the|an?)\s+\w+", text[match.end():], re.I)
                    and not re.match(r"^\s+of\s+(?:the\s+)?(?:Act|Constitution)\b", text[match.end():], re.I)):
                    resolution, detail = "context_not_supported", "unparsed scope follows the numbered reference"
                prefix = text[max(0, match.start() - 120):match.start()]
                explicit_repeal = bool(EXPLICIT_REPEAL.search(prefix))
                editorial = (editorial_repeal(document, line["page"], quote)
                             if resolution == "out_of_corpus" else None)
                historical = (editorial["quote"] if editorial else
                              history(catalog, document, site, end["page"], resolution, prefix, text[match.end():], explicit_repeal))
                identity = (doc, site["id"], match.start(), quote, target)
                digest = hashlib.sha256(json.dumps(identity, ensure_ascii=False).encode()).hexdigest()[:16]
                ref_id = f"{doc}-r{digest}"
                references.append(dict(id=ref_id, offset=match.start(), document=doc, location_id=site["id"], quote=quote,
                                       page=line["page"], end_page=end["page"], kind=kind, target=target,
                                       resolution=resolution, reason=detail, context=context,
                                       historical=historical is not None, historical_evidence=historical,
                                       explicit_repeal=explicit_repeal, editorial_repeal=editorial,
                                       target_page=unit["page"] if unit else None,
                                       target_status=unit["status"] if unit else None,
                                       status_unit=unit["id"] if unit else None))
    if len({ref["id"] for ref in references}) != len(references):
        raise ValueError(f"{doc}: duplicate reference identity")
    return references


def main():
    documents = [load(PARSED / "structure" / f"{row['id']}.json")
                 for row in load(PARSED / "extraction.json")]
    catalog = Catalog(documents)
    all_refs, summary = [], {}
    for document in documents:
        refs = extract(catalog, document)
        resolutions = Counter(ref["resolution"] for ref in refs)
        summary[document["id"]] = dict(total=len(refs), resolved=resolutions["resolved"],
                                       unresolved=len(refs) - resolutions["resolved"],
                                       by_kind=dict(sorted(Counter(ref["kind"] for ref in refs).items())),
                                       by_resolution=dict(sorted(resolutions.items())))
        print(f"{document['id']}: {summary[document['id']]}", flush=True)
        all_refs.extend(refs)
    dump(PARSED / "references.json", all_refs)
    dump(PARSED / "reference-counts.json", summary)
    mentions = {}
    for ref in all_refs:
        key = (ref["location_id"], ref["page"], ref["quote"])
        mentions.setdefault(key, []).append(ref)
    chosen = random.Random(20261208).sample(list(mentions.values()), 50)
    sample = [group[0] | {"mention_targets": [{"target": ref["target"], "resolution": ref["resolution"]}
                                                for ref in group]} for group in chosen]
    dump(RESULTS / "reference-sample.json", sample)
    counts = Counter(ref["resolution"] for ref in all_refs)
    print(f"Stage 4: {len(all_refs)} target rows, {counts['resolved']} resolved,"
          f" {len(all_refs) - counts['resolved']} unresolved")
    print("Kinds:", dict(sorted(Counter(ref["kind"] for ref in all_refs).items())))


if __name__ == "__main__":
    main()

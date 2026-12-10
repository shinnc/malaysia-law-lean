"""Serve regenerated reprints locally. Run scripts/regenerate.sh to prepare inputs."""

import argparse
from collections import Counter, defaultdict
from datetime import date
from html import escape as h
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
from pathlib import Path
import re
from time import perf_counter
from urllib.parse import parse_qs, quote, urlsplit


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "tools/viewer"
DOCUMENTS = ("const", "act56", "act136", "act265", "act388", "act574", "act709")
VERDICTS = {"genuine": "Apparent drafting fault", "historical": "Historical reference",
            "editorial": "Editorial note (not a fault)",
            "unreviewed": "Unreviewed candidate"}
LOCAL_RESULTS = ROOT / ".local/results"
CONTENTS_KINDS = {"part", "chapter", "division", "schedule", "list"}
HEADING_KINDS = CONTENTS_KINDS | {"art", "s"}
NUMBER_QUERY = re.compile(r"(section|s|article|art)\.?\s*(\d+[a-z]*)", re.I)
ROOT_GROUP = re.compile(r"^def (\w+) : RootGroup := ⟨[^\n]+\n(.*?)^\]⟩", re.M | re.S)
LEAN_UNIT = re.compile(r'^  ⟨"([^"]+)", \d+,', re.M)


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def provision_url(unit_id):
    document = unit_id.split("/", 1)[0]
    return f"/doc/{document}#{quote(unit_id)}"


def reprint(document):
    day = date.fromisoformat(document["reprint_as_at"])
    return f"As at {day.day} {day:%B %Y}"


def unit_label(unit):
    kind, label, heading = (unit[key] for key in ("kind", "label", "heading"))
    if kind in {"art", "s"}:
        prefix = "Article" if kind == "art" else "Section"
        return f"{prefix} {label}" + (f" · {heading}" if heading else "")
    if heading:
        return heading
    if kind in {"clause", "subsection", "paragraph", "subparagraph"}:
        return f"({label})"
    if kind == "definition":
        return label
    return f"{kind.capitalize()} {label}"


def lean_groups():
    groups = {}
    for path in sorted((ROOT / "MyLaw/Data").glob("*.lean")):
        source = path.read_text(encoding="utf-8")
        for name, body in ROOT_GROUP.findall(source):
            for unit_id in LEAN_UNIT.findall(body):
                groups[unit_id] = (f"MyLaw.Data.{name}", path.relative_to(ROOT).as_posix())
    return groups


class Viewer:
    def __init__(self):
        self.docs = {key: read_json(ROOT / f"data/parsed/structure/{key}.json")
                     for key in DOCUMENTS}
        self.units = {unit["id"]: unit for doc in self.docs.values() for unit in doc["units"]}
        self.text = {key: " ".join(line["text"] for line in unit["lines"])
                     for key, unit in self.units.items()}
        self.labels = {key: unit_label(unit) for key, unit in self.units.items()}
        self.groups = lean_groups()
        self.references = {}
        self.refs_at = defaultdict(list)
        for ref in read_json(ROOT / "data/parsed/references.json"):
            self.references[ref["id"]] = ref
            self.refs_at[ref["location_id"]].append(ref)

        published = {row["id"]: row for row in read_json(ROOT / "results/faults.json")}
        sources = read_json(ROOT / "results/sources.json")
        cached = read_json(ROOT / "data/raw/MANIFEST.json")
        matching = {row["id"] for row in cached if row["sha256"] == sources[row["id"]]["sha256"]}
        self.findings = []
        for fault in read_json(LOCAL_RESULTS / "faults.json"):
            review = published.get(fault["id"])
            if review and fault["document"] in matching:
                classification = {key: review[key] for key in ("verdict", "reason")}
            else:
                classification = {"verdict": "unreviewed", "reason": fault["note"]}
            self.findings.append(fault | classification)
        self.findings_at = defaultdict(list)
        for finding in self.findings:
            self.findings_at[finding["location_id"]].append(finding)
        self.totals = Counter(finding["verdict"] for finding in self.findings)
        self.search_index = [(key, f"{self.labels[key]} {self.text[key]}".casefold())
                             for key in self.units]
        self.pages = {"/": self.home(), "/findings": self.findings_page({})}
        self.pages.update({f"/doc/{key}": self.document_page(key) for key in self.docs})
        self.stylesheet = (ASSETS / "viewer.css").read_bytes()

    def page(self, title, content, *, current="", query=""):
        def nav(path, label):
            active = ' aria-current="page"' if path == current else ""
            return f'<a href="{path}"{active}>{label}</a>'

        return f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{h(title)} | Malaysia Law</title>
<link rel="stylesheet" href="/viewer.css">
</head>
<body>
<a class="skip" href="#main">Skip to content</a>
<header class="masthead">
  <div class="masthead-inner">
    <a class="brand" href="/">Malaysia Law</a>
    <nav aria-label="Main">{nav("/", "Library")}{nav("/findings", "Findings")}</nav>
    <form class="search" role="search" action="/search">
      <label class="visually-hidden" for="query">Search the reprints</label>
      <input type="search" name="q" id="query" value="{h(query)}" placeholder="Section, article or text">
      <button>Search</button>
    </form>
  </div>
</header>
<main id="main" tabindex="-1">{content}</main>
</body>
</html>
""".encode("utf-8")

    def home(self):
        entries = []
        for key, doc in self.docs.items():
            identifier = f'Act {key[3:]}' if key != "const" else "Constitution"
            entries.append(
                f'<li><span class="instrument">{identifier}</span>'
                f'<a href="/doc/{key}">{h(doc["title"])}</a>'
                f'<span class="date">{h(reprint(doc))}</span></li>'
            )
        return self.page("Library", f"""
<div class="intro">
  <h1>Malaysian federal law</h1>
  <p>Read the English reprints, follow citations and check findings in context.</p>
</div>
<ul class="library">
{''.join(entries)}
</ul>
<p class="library-note">Source: Attorney General’s Chambers English reprints.
Each document shows the date of the edition used in the Lean pilot.</p>
""", current="/")

    def reference_target(self, ref):
        target = ref["target"]
        if ref["resolution"] in {"resolved", "inactive"} and target in self.units:
            return target
        if ref["resolution"] == "inactive" and ref["status_unit"] in self.units:
            return ref["status_unit"]
        return None

    def reference(self, ref, text, *, numbered=False):
        resolution = ref["resolution"]
        state = resolution.replace("_", " ").capitalize()
        target = self.reference_target(ref)
        detail = state
        if ref["reason"]:
            detail += f". {ref['reason']}"
        if target and target != ref["target"]:
            detail += f". Opens {target}, the repealed parent of {ref['target']}"
        elif ref["target"]:
            detail += f" · {ref['target']}"
        attributes = (f'class="reference {resolution}" data-ref="{h(ref["id"])}" '
                      f'data-resolution="{resolution}" title="{h(detail)}"')
        if numbered:
            label = f'{ref["quote"]} · {detail}'
            attributes += f' aria-label="{h(label)}"'
        if target:
            return f'<a {attributes} href="{provision_url(target)}">{h(text)}</a>'
        status = "" if numbered else f' <small class="ref-status">{h(state)}</small>'
        return f'<span {attributes}>{h(text)}{status}</span>'

    def annotated_text(self, key):
        text = self.text[key]
        refs = self.refs_at.get(key, ())
        findings = defaultdict(list)
        for finding in self.findings_at.get(key, ()):
            findings[finding["reference_id"]].append(finding["id"])
        mentions = defaultdict(list)
        unplaced = []
        for ref in refs:
            start = ref["offset"]
            end = start + len(ref["quote"])
            if start >= 0 and text[start:end] == ref["quote"]:
                mentions[start, end].append(ref)
            else:
                unplaced.append(ref)

        parts = []
        previous = 0
        for (start, end), rows in sorted(mentions.items()):
            if start < previous:
                unplaced.extend(rows)
                continue
            parts.append(h(text[previous:start]))
            printed = text[start:end]
            if len(rows) == 1:
                phrase = self.reference(rows[0], printed)
            else:
                links = " ".join(self.reference(ref, f"[{n}]", numbered=True)
                                 for n, ref in enumerate(rows, 1))
                phrase = f'{h(printed)}<sup class="ref-targets">{links}</sup>'
            ids = [finding_id for ref in rows for finding_id in findings[ref["id"]]]
            if ids:
                phrase = f'<mark data-findings="{h(" ".join(ids))}">{phrase}</mark>'
            parts.append(phrase)
            previous = end
        parts.append(h(text[previous:]))
        body = "".join(parts)
        unit = self.units[key]
        if not refs and unit["heading"] and unit["lines"]:
            first = unit["lines"][0]["text"]
            if first.casefold() == unit["heading"].casefold():
                body = h(text[len(first):].lstrip())
        if unplaced:
            items = []
            for ref in unplaced:
                entry = self.reference(ref, ref["quote"])
                if ids := findings[ref["id"]]:
                    entry = f'<mark data-findings="{h(" ".join(ids))}">{entry}</mark>'
                items.append(f"<li>{entry}</li>")
            body += f'<aside class="unplaced">References in this provision<ul>{"".join(items)}</ul></aside>'
        return body

    def finding_target(self, finding):
        ref = self.references[finding["reference_id"]]
        target = self.reference_target(ref)
        if target:
            label = f"Target · {target}"
            if target != ref["target"]:
                label = f"Repealed parent · {target}"
            return f'<a href="{provision_url(target)}">{h(label)}</a>'
        label = f"Target unavailable · {ref['target']}" if ref["target"] else "Target outside this library"
        return h(label)

    def finding_note(self, finding):
        verdict = finding["verdict"]
        lean = re.search(r"\bLean: ([\w.]+)\.", finding["note"])
        lean_text = f'<div class="lean">Lean finding <code>{h(lean[1])}</code></div>' if lean else ""
        return (f'<aside class="finding-note" id="finding-{finding["id"]}">'
                f'<span class="badge {verdict}">{VERDICTS[verdict]}</span> '
                f'<span class="page-number">PDF p. {finding["page"]}</span>'
                f'<p>{h(finding["reason"])}</p><div>{self.finding_target(finding)}</div>'
                f'{lean_text}</aside>')

    def document_page(self, key):
        doc = self.docs[key]
        sections, contents = [], []
        depths = {key: -1}
        for unit in doc["units"]:
            uid = unit["id"]
            if uid != key:
                depths[uid] = depths[unit["parent"]] + 1
            depth = max(0, depths[uid])
            anchor = quote(uid)
            label = h(self.labels[uid])
            definition, file = self.groups[uid]
            metadata = (f'<div class="lean"><code>{h(uid)}</code> · '
                        f'<code>{h(definition)}</code> · <code>{h(file)}</code></div>')
            if uid == key:
                sections.append(
                    f'<div class="document-meta" id="{h(uid)}"><span class="date">'
                    f'{h(reprint(doc))}</span>{metadata}</div>'
                )
                continue
            kind, status = unit["kind"], unit["status"]
            if kind in CONTENTS_KINDS:
                contents.append(f'<li><a href="#{anchor}">{label}</a></li>')
            heading_tag = f"h{min(depth + 2, 6)}" if kind in HEADING_KINDS else "span"
            inactive = (f'<span class="badge inactive">{h(status.replace("_", " ").capitalize())}</span>'
                        if status != "in_force" else "")
            text = self.annotated_text(uid)
            notes = "".join(self.finding_note(finding) for finding in self.findings_at.get(uid, ()))
            sections.append(
                f'<div class="unit unit-{kind}" id="{h(uid)}" style="--depth:{depth}">\n'
                f'<div class="unit-header"><{heading_tag} class="unit-label">{label}</{heading_tag}> '
                f'{inactive}<a class="permalink" href="#{anchor}" aria-label="Link to {label}">#</a>'
                f'<span class="page-number">p. {unit["page"]}</span></div>\n'
                f'<div class="law-text">{text}</div>\n{notes}{metadata}\n</div>'
            )
        picker = "".join(f'<li><a href="/doc/{other}">{h(other_doc["title"])}</a></li>'
                         for other, other_doc in self.docs.items() if other != key)
        return self.page(doc["title"], f"""
<div class="reader">
  <aside class="reader-sidebar">
    <details>
      <summary>Switch document</summary>
      <ul>{picker}</ul>
    </details>
    <details open>
      <summary>Contents</summary>
      <nav aria-label="Document contents"><ul>{''.join(contents)}</ul></nav>
    </details>
    <p>Page numbers are from the PDF. Dashed citations have a resolution note.
    Numbered links show separate targets for the same phrase.</p>
  </aside>
  <article class="document">
    <h1>{h(doc["title"])}</h1>
    {''.join(sections)}
  </article>
</div>
""")

    def findings_page(self, query):
        verdict = query.get("verdict", [""])[0]
        document = query.get("document", [""])[0]

        def options(entries, selected):
            return "".join(f'<option value="{h(key)}"{" selected" if key == selected else ""}>'
                           f'{h(label)}</option>' for key, label in entries)

        rows = []
        for finding in self.findings:
            if verdict and finding["verdict"] != verdict:
                continue
            if document and finding["document"] != document:
                continue
            key = finding["location_id"]
            title = self.docs[finding["document"]]["title"]
            label = self.labels[key]
            rows.append(f"""
<li data-finding="{h(finding["id"])}">
  <div class="finding-heading">
    <span class="badge {finding["verdict"]}">{VERDICTS[finding["verdict"]]}</span>
    <span class="page-number">PDF p. {finding["page"]}</span>
  </div>
  <a class="finding-source" href="{provision_url(key)}">{h(title)} · {h(label)} <code>{h(key)}</code></a>
  <blockquote>{h(finding["quote"])}</blockquote>
  <p>{h(finding["reason"])}</p>
  <p class="target">{self.finding_target(finding)}</p>
</li>""")

        doc_options = ((key, doc["title"]) for key, doc in self.docs.items())
        displayed = (f"<p>{len(rows)} matching findings</p>" if verdict or document else "")
        empty = "<p>No findings match these filters.</p>" if not rows else ""
        unreviewed = f' · {self.totals["unreviewed"]} unreviewed' if self.totals["unreviewed"] else ""
        return self.page("Findings", f"""
<div class="intro">
  <h1>Findings</h1>
  <p>{len(self.findings)} rows · {self.totals["genuine"]} genuine · {self.totals["historical"]} historical · {self.totals["editorial"]} editorial{unreviewed}</p>
</div>
<form class="filters" action="/findings">
  <label>Verdict <select name="verdict"><option value="">All verdicts</option>
  {options(VERDICTS.items(), verdict)}</select></label>
  <label>Document <select name="document"><option value="">All documents</option>
  {options(doc_options, document)}</select></label>
  <button>Apply filters</button>
</form>
<p class="source-note">Reviewed verdicts apply to the published reprint bytes and finding IDs.
The Act 709 editorial repeal note retains its automated historical flag.</p>
{displayed}{empty}
<ol class="findings">{''.join(rows)}</ol>
""", current="/findings")

    def search_page(self, query):
        term = " ".join(query.get("q", [""])[0].split())
        phrase = term.casefold()
        number = NUMBER_QUERY.fullmatch(phrase)
        matches = []
        if number:
            kind = "s" if number[1].startswith("s") else "art"
            matches = [key for key, unit in self.units.items()
                       if unit["kind"] == kind and unit["label"].casefold() == number[2]]
        elif phrase:
            matches = [key for key, text in self.search_index if phrase in text]

        rows = []
        for key in matches[:100]:
            doc = self.docs[key.split("/", 1)[0]]
            text = self.text[key]
            offset = max(0, text.casefold().find(phrase) - 55)
            excerpt = ("…" if offset else "") + text[offset:offset + 165]
            if len(text) > offset + 165:
                excerpt += "…"
            rows.append(f'<li><a href="{provision_url(key)}">'
                        f'{h(self.labels[key])}</a> <span class="page-number">p. {self.units[key]["page"]}</span>'
                        f'<div class="date">{h(doc["title"])} · <code>{h(key)}</code></div>'
                        f'<p>{h(excerpt)}</p></li>')
        if not term:
            summary = "Enter a section number, article number or phrase."
        elif len(matches) > 100:
            summary = f"Showing the first 100 of {len(matches)} results for “{h(term)}”."
        else:
            summary = f"{len(matches)} results for “{h(term)}”."
        return self.page("Search", f'<div class="intro"><h1>Search</h1><p>{summary}</p></div>'
                         f'<ol class="search-results">{"".join(rows)}</ol>', query=term)


def make_server(viewer, port):
    class Handler(BaseHTTPRequestHandler):
        def do_GET(self):
            target = urlsplit(self.path)
            query = parse_qs(target.query)
            content_type = "text/html; charset=utf-8"
            if target.path == "/viewer.css":
                content, content_type = viewer.stylesheet, "text/css; charset=utf-8"
            elif target.path == "/search":
                content = viewer.search_page(query)
            elif target.path == "/findings" and query:
                content = viewer.findings_page(query)
            elif target.path in viewer.pages:
                content = viewer.pages[target.path]
            else:
                self.send_error(404)
                return
            self.send_response(200)
            self.send_header("Content-Type", content_type)
            self.send_header("Content-Length", str(len(content)))
            self.end_headers()
            self.wfile.write(content)

    return ThreadingHTTPServer(("127.0.0.1", port), Handler)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=8780, help="local port (default 8780, 0 picks a free port)")
    args = parser.parse_args()
    started = perf_counter()
    try:
        viewer = Viewer()
    except FileNotFoundError:
        parser.exit(1, "Local reprint data is missing. Run scripts/regenerate.sh first.\n")
    seconds = perf_counter() - started
    try:
        server = make_server(viewer, args.port)
    except OSError as error:
        parser.exit(1, f"Could not listen on 127.0.0.1:{args.port}: {error}\n")
    with server:
        print(f"Generated {len(viewer.pages)} pages in {seconds:.3f} s.", flush=True)
        print(f"Serving at http://127.0.0.1:{server.server_port}/", flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()

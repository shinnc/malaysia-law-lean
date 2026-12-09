"""Build the findings-only site from the tracked publication records."""

import re
from collections import Counter
from html import escape as h
from pathlib import Path
from shutil import copyfile

from acquire import PORTAL, SOURCES, source_url
from common import ROOT, load
from landing import DESCRIPTION, landing

SITE = ROOT / "site"
ASSETS = Path(__file__).resolve().parent / "site"
REPO_URL = None
SITE_FONTS = (
    "OFL.txt", "caveat-latin-700-normal.woff2",
    "newsreader-latin-400-normal.woff2", "newsreader-latin-600-normal.woff2",
)
VERDICTS = {"genuine": "Genuine fault", "historical": "Historical reference"}
DISCLAIMER = " ".join((ROOT / "DISCLAIMER").read_text(encoding="utf-8").split())
NAV = {"index.html": "Overview", "findings.html": "Findings", "stats.html": "Stats", "about.html": "About"}


def read_records():
    documents = load(ROOT / "results/sources.json")
    findings = load(ROOT / "results/faults.json")
    if documents.keys() != SOURCES.keys():
        raise ValueError("Publication sources differ from the acquisition list")

    seen = set()
    for row in findings:
        key = row["id"]
        doc = documents[row["document"]]
        if not re.fullmatch(r"[a-f0-9]{16}", key) or key in seen:
            raise ValueError(f"Invalid or duplicate finding ID: {key}")
        if row["verdict"] not in VERDICTS or not 0 < len(row["quote"]) <= 200:
            raise ValueError(f"Invalid verdict or quote length for {key}")
        if not 1 <= row["page"] <= row["end_page"] <= doc["pages"]:
            raise ValueError(f"Invalid PDF page for {key}")
        if row["source_url"] != pdf_link(row["document"], doc, row["page"])[0]:
            raise ValueError(f"Incorrect source URL for {key}")
        seen.add(key)
    return documents, findings


def pdf_link(key, doc, page=None):
    url = source_url(key)
    if doc["http_status"] != 200:
        return PORTAL + "/", f"Open the AGC portal (PDF HEAD returned {doc['http_status']})"
    if page is None:
        return url, "Open the official PDF"
    return f"{url}#page={page}", f"Open the PDF at page {page}"


def link(url, text):
    return f'<a href="{h(url)}">{h(text)}</a>'


def page(title, body, current, prefix="", *, heading=None, heading_class=None):
    nav = []
    for filename, label in NAV.items():
        active = ' aria-current="page"' if current == filename else ""
        nav.append(f'      <a href="{prefix}{filename}"{active}>{label}</a>')
    head = f'\n  <script src="{prefix}reveal.js" defer></script>'
    main_class = "wrap data-page"
    heading_attr = f' class="{heading_class}"' if heading_class else ""
    heading_html = f'\n    <h1{heading_attr} data-observe>{heading or f"<mark>{h(title)}</mark>"}</h1>'
    anchors = ""
    if current == "index.html":
        head = f'''
  <meta name="description" content="{h(DESCRIPTION)}">
  <meta property="og:type" content="website">
  <meta property="og:title" content="{h(title)}">
  <meta property="og:description" content="{h(DESCRIPTION)}">
  <link rel="stylesheet" href="landing.css">
  <script src="landing.js" defer></script>'''
        main_class = "wrap"
        heading_html = ""
        anchors = '''
      <nav class="chapter-nav" aria-label="On this page">
        <a href="#eli5">ELI5</a>
        <a href="#how">Method</a>
        <a href="#reproduce">Reproduce</a>
      </nav>'''
    return f"""<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{h(title)} | Malaysia Law in Lean</title>
  <link rel="stylesheet" href="{prefix}site.css">{head}
</head>
<body{(' class="landing"' if current == 'index.html' else '')}>
  <a class="skip" href="#content">Skip to content</a>
  <header class="mast">
    <div class="wrap">
      <a class="brand" href="{prefix}index.html">Malaysia Law in <span class="brand-code">Lean</span></a>
      <nav aria-label="Main navigation">
{chr(10).join(nav)}
      </nav>{anchors}
    </div>
  </header>
  <main class="{main_class}" id="content" tabindex="-1">{heading_html}
{body}
  </main>
  <footer class="wrap">
    <p>{h(DISCLAIMER, quote=False)}</p>
  </footer>
</body>
</html>
"""


def badge(verdict):
    return f'<span class="badge verdict-{verdict}">{VERDICTS[verdict]}</span>'


def finding_list(findings, documents):
    options = "\n".join(
        f'          <option value="{key}">{h(doc["title"])}</option>' for key, doc in documents.items()
    )
    entries = []
    for row in findings:
        key, verdict, doc = row["id"], row["verdict"], row["document"]
        entries.append(f"""      <li class="verdict-{verdict}" data-observe data-finding="{key}" data-verdict="{verdict}" data-document="{doc}">
        <h2>{link(f"finding/{key}.html", row["location_id"])}</h2>
        <p class="meta">{h(documents[doc]["title"])} · PDF page {row["page"]}</p>
        <p class="citation"><q>{h(row["quote"])}</q></p>
        {badge(verdict)}
      </li>""")
    return f"""    <p class="lede">Browse the flagged records by verdict and source document.</p>
    <div class="filters" hidden>
      <div>
        <label for="verdict">Verdict</label>
        <select id="verdict">
          <option value="">All verdicts</option>
          <option value="genuine">Genuine faults</option>
          <option value="historical">Historical references</option>
        </select>
      </div>
      <div>
        <label for="document">Document</label>
        <select id="document">
          <option value="">All documents</option>
{options}
        </select>
      </div>
    </div>
    <p id="match-count" role="status">{len(findings)} findings</p>
    <ol id="findings" class="findings" role="list">
{chr(10).join(entries)}
    </ol>
    <script src="filter.js" defer></script>"""


def finding_detail(row, doc):
    page_number = str(row["page"])
    if row["page"] != row["end_page"]:
        page_number += f'–{row["end_page"]}'
    source_url, source_label = pdf_link(row["document"], doc, row["page"])
    note, _, lean = row["note"].partition(" Lean: ")
    evidence = ""
    if lean:
        target, _, note = note.removeprefix("Target ").partition(". ")
        evidence = f"""
      <dl class="details evidence">
        <div><dt>Target</dt><dd><code>{h(target)}</code></dd></div>
        <div><dt>Lean proof</dt><dd><code>{h(lean.removesuffix("."))}</code></dd></div>
      </dl>"""
    return f"""    <p>{badge(row["verdict"])}</p>
    <p class="lede">{h(doc["title"])}</p>
    <dl class="details">
      <div><dt>Reprint date</dt><dd>{h(doc["reprint_as_at"])}</dd></div>
      <div><dt>PDF page</dt><dd>{page_number}</dd></div>
      <div><dt>Source</dt><dd>{h(doc["source"])}</dd></div>
    </dl>
    <article class="sheet detail-sheet verdict-{row["verdict"]}" data-observe>
      <h2>Printed <mark>reference</mark></h2>
      <blockquote><p>{h(row["quote"])}</p></blockquote>
      <div class="data-section">
        <h2>Reason for <mark>verdict</mark></h2>
        <p>{h(row["reason"])}</p>
        <p class="meta">{h(note)}</p>
      </div>{evidence}
      <a class="notebook-button" href="{h(source_url)}">{h(source_label)}</a>
    </article>
    <p class="data-back"><a class="text-link" href="../findings.html">← Back to all findings</a></p>"""


def stats(findings, documents):
    by_doc = Counter((row["document"], row["verdict"]) for row in findings)
    table = []
    for key, doc in documents.items():
        table.append(f"""          <tr>
            <th scope="row">
              {link(f"about.html#{key}", doc["title"])}
              <span class="meta reprint-date">{h(doc["reprint_as_at"])}</span>
            </th>
            <td>{by_doc[key, "genuine"]}</td><td>{by_doc[key, "historical"]}</td>
          </tr>""")
    counts = Counter(row["verdict"] for row in findings)
    evidence = load(ROOT / "results/verification.json")
    return f"""    <div class="table-scroll" tabindex="0" role="region" aria-label="Findings by reprint and reviewed verdict">
      <table>
        <caption>Findings by reprint and reviewed verdict</caption>
        <thead><tr>
          <th scope="col">Reprint</th><th scope="col">Genuine</th><th scope="col">Historical</th>
        </tr></thead>
        <tbody>
{chr(10).join(table)}
        </tbody>
        <tfoot><tr>
          <th scope="row">Total</th><td>{counts["genuine"]}</td><td>{counts["historical"]}</td>
        </tr></tfoot>
      </table>
    </div>
    <section class="data-section" data-observe>
      <h2>Reading the <mark>totals</mark></h2>
      <p>{evidence["table_checked"]} of {len(findings)} findings have a Lean lookup certificate.
      The remaining finding is an editorial note about repeal.</p>
      <p>Two rows record the two targets of one printed reference in the Employment Act.</p>
    </section>"""


def about(documents):
    sources = []
    for key, doc in documents.items():
        label = "Amendments through" if doc["date_basis"] == "cover amendments through" else "As at"
        act = f" (Act {key[3:]})" if key.startswith("act") else ""
        sources.append(f"""      <section class="source" id="{key}">
        <h3>{h(doc["title"] + act)}</h3>
        <p>{label} {h(doc["reprint_as_at"])} · {link(*pdf_link(key, doc))}</p>
      </section>""")
    return f"""    <section class="data-section" data-observe>
      <h2>How to read a <mark>verdict</mark></h2>
      <p>{badge("genuine")} A citation that appears broken or outdated in the reviewed reprint.</p>
      <p>{badge("historical")} A reference to earlier law in a context where that reference makes sense.</p>
      <p>Lean checks target lookups against provision tables produced from the English reprints.
      Later amendments, legal effect, the authoritative language and completeness of extraction
      are outside this check.</p>
    </section>
    <section class="data-section" data-observe>
      <h2>Sources and <mark>reprint dates</mark></h2>
      <p>Attorney General's Chambers, Malaysia</p>
{chr(10).join(sources)}
    </section>
    <section class="data-section" data-observe>
      <h2>Terms of use and <mark>licence</mark></h2>
      <p>AGC's terms describe downloads for reference. Section 3 of the Copyright Act 1987
      excludes official legislative texts from the definition of a literary work. The portal
      gives no explicit licence to republish its reprints, whose editorial material may have
      a different status. This publication includes only short citation excerpts.</p>
      <p><a href="{PORTAL}/tnc.php">AGC terms of use</a></p>
      <p>The MIT licence covers Shinn Chong's code and findings. AGC asserts copyright in its
      publications. The licence excludes law text and AGC reprints.</p>
    </section>"""


def main():
    documents, findings = read_records()
    counts = load(ROOT / "results/landing-stats.json")
    notebook = landing(findings, documents, counts, REPO_URL)
    notebook = "\n".join(line.rstrip() for line in notebook.strip("\n").splitlines())
    pages = {
        "index.html": page(
            "Malaysian law, checked by a proof assistant",
            notebook,
            "index.html",
        ),
        "findings.html": page("Findings", finding_list(findings, documents), "findings.html"),
        "stats.html": page("Stats", stats(findings, documents), "stats.html"),
        "about.html": page("About and terms", about(documents), "about.html", heading="About and <mark>terms</mark>"),
    }
    for row in findings:
        name = f'finding/{row["id"]}.html'
        body = finding_detail(row, documents[row["document"]])
        pages[name] = page(row["location_id"], body, None, "../", heading_class="finding-title")
    for name, contents in pages.items():
        destination = SITE / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_text(contents, encoding="utf-8")
    for stale in (SITE / "finding").glob("*.html"):
        if re.fullmatch(r"[a-f0-9]{16}", stale.stem) and f"finding/{stale.name}" not in pages:
            stale.unlink()
    (SITE / "fonts").mkdir(exist_ok=True)
    assets = ("site.css", "filter.js", "reveal.js", "landing.css", "landing.js",
              *(f"fonts/{filename}" for filename in SITE_FONTS))
    for filename in assets:
        copyfile(ASSETS / filename, SITE / filename)
    print(f"Built {len(pages)} pages for {len(findings)} findings from {len(documents)} reprints.")


if __name__ == "__main__":
    main()

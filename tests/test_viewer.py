"""Check the viewer's HTML and its loopback HTTP routes with stdlib unittest."""

from collections import Counter
from html.parser import HTMLParser
from threading import Thread
from time import perf_counter
import unittest
from urllib.parse import unquote, urlencode, urlsplit
from urllib.request import urlopen

from audit_inputs import NEEDS_CORPUS
from tools.viewer import DOCUMENTS, LOCAL_RESULTS, ROOT, Viewer, make_server, read_json


class Page(HTMLParser):
    def __init__(self, content):
        super().__init__()
        self.ids = Counter()
        self.unit = None
        self.references = {}
        self.findings = {}
        self.marks = {}
        self.mark = None
        self.finding = None
        self.feed(content.decode("utf-8"))

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        classes = attrs.get("class", "").split()
        if "id" in attrs:
            self.ids[attrs["id"]] += 1
        if "unit" in classes:
            self.unit = attrs["id"]
        if "data-ref" in attrs:
            self.references.setdefault(attrs["data-ref"], []).append((tag, self.unit, attrs))
        if tag == "mark" and "data-findings" in attrs:
            self.mark = attrs["data-findings"].split()
            for key in self.mark:
                self.marks[key] = ""
        if "data-finding" in attrs:
            self.finding = attrs["data-finding"]
        if "finding-source" in classes:
            self.findings[self.finding] = attrs["href"]

    def handle_endtag(self, tag):
        if tag == "mark":
            self.mark = None
        if tag == "li":
            self.finding = None

    def handle_data(self, data):
        for key in self.mark or ():
            self.marks[key] += data


@unittest.skipUnless((ROOT / "data/parsed").is_dir(), NEEDS_CORPUS)
class ViewerTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        started = perf_counter()
        cls.viewer = Viewer()
        generation = perf_counter() - started
        largest, content = max(cls.viewer.pages.items(), key=lambda item: len(item[1]))
        print(f"Generated {len(cls.viewer.pages)} pages in {generation:.3f} s. "
              f"Largest HTML: {largest}, {len(content):,} bytes.", flush=True)

    def check_pages(self, pages, *, source):
        parsed = {path: Page(content) for path, content in pages.items()}
        home = pages["/"]
        self.assertIn(b"Malaysian federal law", home)
        unit_ids = set()
        references = {}
        marks = {}
        for key in DOCUMENTS:
            path = f"/doc/{key}"
            self.assertIn(f'href="{path}"'.encode(), home)
            self.assertIn(b"As at ", pages[path])
            for unit in self.viewer.docs[key]["units"]:
                uid = unit["id"]
                self.assertEqual(parsed[path].ids[uid], 1, uid)
                unit_ids.add(uid)
            self.assertFalse(references.keys() & parsed[path].references.keys())
            references.update(parsed[path].references)
            marks.update(parsed[path].marks)
        self.assertEqual(set(self.viewer.groups), unit_ids)
        self.assertIn(b"MyLaw.Data.Act574_s300", pages["/doc/act574"])
        self.assertIn(b'id="act574/s300/exception1"', pages["/doc/act574"])
        self.assertIn(b'>Repealed</span>', pages["/doc/const"])

        def check_anchor(url, expected=None):
            target = urlsplit(url)
            unit = unquote(target.fragment)
            self.assertEqual(parsed[target.path].ids[unit], 1, url)
            if expected is not None:
                self.assertEqual(unit, expected)

        raw_refs = read_json(ROOT / "data/parsed/references.json")
        self.assertEqual(references.keys(), {ref["id"] for ref in raw_refs})
        counts, links = Counter(), Counter()
        for ref in raw_refs:
            entries = references[ref["id"]]
            self.assertEqual(len(entries), 1, ref["id"])
            tag, source_unit, attrs = entries[0]
            state = attrs["data-resolution"]
            counts[state] += 1
            self.assertEqual(source_unit, ref["location_id"])
            self.assertEqual(state, ref["resolution"])
            if ref["reason"]:
                self.assertIn(ref["reason"], attrs["title"])
            target = ref["target"]
            if state == "inactive" and target not in unit_ids:
                target = ref["status_unit"]
                self.assertIn("repealed parent", attrs["title"])
            if state in {"resolved", "inactive"} and target in unit_ids:
                self.assertEqual(tag, "a")
                links[state] += 1
                check_anchor(attrs["href"], target)
            else:
                self.assertEqual(tag, "span")
                self.assertNotIn("href", attrs)

        self.assertEqual(counts, Counter(ref["resolution"] for ref in raw_refs))
        for phrase, target in (("Clause (4)", "const/art1/4"), ("Clause (2)", "const/art1/2")):
            ref = next(ref for ref in raw_refs
                       if ref["location_id"] == "const/art1/3" and ref["quote"] == phrase)
            _, _, attrs = references[ref["id"]][0]
            self.assertIn(f">{phrase}</a>".encode(), pages["/doc/const"])
            check_anchor(attrs["href"], target)
        print(f"{source} references by resolution: {dict(sorted(counts.items()))}. "
              f"Clickable targets: {dict(sorted(links.items()))}.", flush=True)

        faults = read_json(LOCAL_RESULTS / "faults.json")
        findings = parsed["/findings"].findings
        self.assertEqual(len(findings), 26)
        self.assertEqual(set(findings), {row["id"] for row in faults})
        self.assertEqual(set(marks), set(findings))
        self.assertIn("26 rows · 9 genuine · 16 historical · 1 editorial".encode(), pages["/findings"])
        for row in faults:
            check_anchor(findings[row["id"]], row["location_id"])
            self.assertIn(row["quote"], marks[row["id"]])
        for doc, key, page, phrase, verdict in (
            ("act265", "24634cca7365acda", 74, "subsection (1)", "Apparent drafting fault"),
            ("const", "9639295c2591106e", 50, "Article 16a or 17", "Historical reference"),
            ("act709", "53fbaea624112069", 12, "the *Companies Act 1965 [Act 125]", "Editorial note (not a fault)"),
        ):
            self.assertIn(phrase, marks[key])
            body = pages[f"/doc/{doc}"].decode()
            note = body.split(f'id="finding-{key}">', 1)[1].split("</aside>", 1)[0]
            self.assertIn(verdict, note)
            self.assertIn(f"PDF p. {page}", note)

    def check_forms(self, fetch):
        for query, target in (
            ("s300", b"/doc/act574#act574/s300"),
            ("s.300", b"/doc/act574#act574/s300"),
            ("Article 25", b"/doc/const#const/art25"),
            ("art 25", b"/doc/const#const/art25"),
            ("Notwithstanding subsection (1)", b"/doc/act265#act265/s67/2"),
        ):
            self.assertIn(b'href="' + target + b'"', fetch("/search", {"q": [query]}))
        filtered = fetch("/findings", {"document": ["act265"], "verdict": ["genuine"]})
        self.assertEqual(len(Page(filtered).findings), 5)
        empty = fetch("/findings", {"document": ["act265"], "verdict": ["historical"]})
        self.assertFalse(Page(empty).findings)
        self.assertIn(b"No findings match", empty)

    def test_generated_pages(self):
        self.check_pages(self.viewer.pages, source="Generated HTML")
        self.check_forms(lambda path, params: self.viewer.search_page(params) if path == "/search"
                         else self.viewer.findings_page(params))

    def test_http_pages(self):
        try:
            server = make_server(self.viewer, 0)
        except OSError as error:
            self.fail(f"Could not start the loopback server on a free port: {error}")
        thread = Thread(target=server.serve_forever)
        thread.start()
        self.addCleanup(thread.join)
        self.addCleanup(server.server_close)
        self.addCleanup(server.shutdown)
        self.assertEqual(server.server_address[0], "127.0.0.1")
        base = f"http://127.0.0.1:{server.server_port}"

        def fetch(path, params=None):
            if params:
                path += "?" + urlencode(params, doseq=True)
            with urlopen(base + path, timeout=10) as response:
                self.assertEqual(response.status, 200, path)
                content = response.read()
                self.assertEqual(len(content), int(response.headers["Content-Length"]))
                return content

        pages = {}
        times = {}
        for path in self.viewer.pages:
            started = perf_counter()
            pages[path] = fetch(path)
            times[path] = perf_counter() - started
        largest = max(pages, key=lambda path: len(pages[path]))
        print(f"HTTP 200 from all {len(pages)} pages. Largest fetch: {largest}, "
              f"{len(pages[largest]):,} bytes in {times[largest]:.4f} s.", flush=True)
        self.check_pages(pages, source="HTTP HTML")
        self.check_forms(fetch)
        self.assertEqual(fetch("/viewer.css"), self.viewer.stylesheet)


if __name__ == "__main__":
    unittest.main()

"""Download the selected AGC PDFs or verify and count the offline cache."""

import argparse
import hashlib
import time
from datetime import datetime, timezone
from urllib.parse import quote, urlsplit
from urllib.request import HTTPRedirectHandler, Request, build_opener

from common import RAW, ROOT, dump, load

PORTAL = "https://lom.agc.gov.my"
BASE = PORTAL + "/ilims/upload/portal/akta/"
SOURCES = {
    "const": "outputaktap/2630992_BI/REPRINT 2025 - BI WJW25\uf0220908 Teks B5.pdf",
    "act388": "outputaktap/16312_BI/Act 388 (Muktamad).pdf",
    "act136": "LOM/EN/Act 136.pdf",
    "act709": "outputaktap/3301061_BI/Act 709 (Reprint 2026).pdf",
    "act265": "outputaktap/1744567_BI/Reprint Act 265 (Final).pdf",
    "act56": "LOM/EN/reprint Act 56 (Reprint 2017).pdf",
    "act574": "outputaktap/1841145_BI/WJW23\uf0221011 Act 574.pdf",
}
MANIFEST = RAW / "MANIFEST.json"


def source_url(doc):
    return BASE + quote(SOURCES[doc], safe="/")


class PortalRedirect(HTTPRedirectHandler):
    """Keep redirects on AGC and put them under the same request interval."""

    last_request = None

    def wait_for_request(self, url):
        parsed = urlsplit(url)
        if parsed.scheme != "https" or parsed.netloc != "lom.agc.gov.my":
            raise ValueError(f"Unexpected download host: {parsed.netloc}")
        if self.last_request is not None:
            time.sleep(max(0, 2.1 - (time.monotonic() - self.last_request)))
        self.last_request = time.monotonic()

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        self.wait_for_request(newurl)
        return super().redirect_request(req, fp, code, msg, headers, newurl)


def verify(manifest):
    assert manifest, "No cached PDFs"
    names = {entry["id"] for entry in manifest}
    assert names == set(SOURCES), f"Cache differs from source list: {names ^ set(SOURCES)}"
    assert len(names) == len(manifest), "Duplicate manifest ID"
    assert {entry["file"] for entry in manifest} == {path.name for path in RAW.glob("*.pdf")}, (
        "PDF files and manifest differ"
    )
    for entry in manifest:
        data = (RAW / entry["file"]).read_bytes()
        assert data.startswith(b"%PDF-"), f"{entry['file']}: not a PDF"
        assert len(data) == entry["bytes"], f"{entry['file']}: size changed"
        assert hashlib.sha256(data).hexdigest() == entry["sha256"], f"{entry['file']}: checksum changed"
        print(f"{entry['id']}: {len(data):,} bytes sha256={entry['sha256']}")
    print(f"Stage 1: {len(manifest)} PDFs, {sum(row['bytes'] for row in manifest):,} bytes")


def verify_reviewed(manifest, sources):
    if {row["id"]: row["sha256"] for row in manifest} != {
        key: doc["sha256"] for key, doc in sources.items()
    }:
        raise ValueError("Cached PDF digests differ from the reviewed sources")


def download():
    RAW.mkdir(parents=True, exist_ok=True)
    guard = PortalRedirect()
    opener = build_opener(guard)
    cache = {entry["id"]: entry for entry in load(MANIFEST)} if MANIFEST.exists() else {}
    for doc in SOURCES:
        if doc in cache:
            continue
        url = source_url(doc)
        guard.wait_for_request(url)
        with opener.open(Request(url, headers={"User-Agent": "Malaysia-law-local-pilot/1.0"}), timeout=60) as reply:
            data = reply.read()
            final_url = reply.geturl()
        assert data.startswith(b"%PDF-"), f"{url}: response was not a PDF"
        retrieved = datetime.now(timezone.utc).isoformat(timespec="seconds")
        filename = doc + ".pdf"
        print(f"Downloaded {doc}: {len(data):,} bytes", flush=True)
        (RAW / filename).write_bytes(data)
        cache[doc] = dict(id=doc, file=filename, url=url, final_url=final_url,
                          retrieved_at=retrieved, bytes=len(data), sha256=hashlib.sha256(data).hexdigest())
        dump(MANIFEST, [cache[key] for key in SOURCES if key in cache])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true", help="Download PDFs missing from the manifest")
    parser.add_argument("--reviewed", action="store_true", help="Require the published PDF digests")
    args = parser.parse_args()
    if args.download:
        download()
    manifest = load(MANIFEST)
    verify(manifest)
    if args.reviewed:
        verify_reviewed(manifest, load(ROOT / "results/sources.json"))


if __name__ == "__main__":
    main()

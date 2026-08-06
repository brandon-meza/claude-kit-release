#!/usr/bin/env python3
"""scopus-research - a thin, compliant Elsevier/Scopus API client for /deep-dive.

Subcommands: search | abstract | fulltext | open

Auth: reads ELSEVIER_API_KEY (and optional ELSEVIER_INSTTOKEN) from the environment,
falling back to ~/.bashrc so it works even in a session that did not inherit the export.
Secrets are only ever sent as request headers; they are never printed.

Metadata + citation weights work with the key alone. Full text (ScienceDirect) needs
entitlement - an INSTTOKEN or an on-campus/entitled IP - otherwise it returns 403.
"""
import os
import re
import sys
import json
import argparse
import pathlib
import urllib.request
import urllib.parse
import urllib.error

BASE = "https://api.elsevier.com/content"


def _from_bashrc(name):
    try:
        for ln in pathlib.Path.home().joinpath(".bashrc").read_text().splitlines():
            m = re.match(r"\s*(?:export\s+)?" + re.escape(name) + r"\s*=\s*(.+?)\s*$", ln)
            if m:
                return m.group(1).strip().strip('"').strip("'")
    except Exception:
        pass
    return None


def _secret(name):
    return os.environ.get(name) or _from_bashrc(name)


def _headers(accept="application/json"):
    key = _secret("ELSEVIER_API_KEY")
    if not key:
        sys.exit("ERROR: ELSEVIER_API_KEY not found in env or ~/.bashrc")
    h = {"X-ELS-APIKey": key, "Accept": accept}
    tok = _secret("ELSEVIER_INSTTOKEN")
    if tok:
        h["X-ELS-Insttoken"] = tok
    return h


def _hint(code):
    return {
        401: "key rejected - check ELSEVIER_API_KEY",
        402: "paywalled - no API entitlement for this content",
        403: "not entitled from this host - set ELSEVIER_INSTTOKEN or run on an on-campus/entitled IP",
        404: "not found - check the DOI/PII/id",
        429: "rate-limited - wait ~30s and retry",
    }.get(code, "")


def _get(url, accept="application/json"):
    req = urllib.request.Request(url, headers=_headers(accept))
    try:
        with urllib.request.urlopen(req, timeout=90) as r:
            return r.status, r.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode("utf-8", "replace")
    except Exception as e:
        return 0, str(e)


def _fail(cmd, code, body, extra=""):
    msg = f"{cmd} HTTP {code}: {_hint(code)}"
    if extra:
        msg += "\n" + extra
    sys.exit(msg + "\n" + (body or "")[:300])


# ---- search ----
def cmd_search(a):
    fields = a.field or ("dc:title,dc:creator,prism:coverDate,prism:publicationName,"
                         "prism:volume,prism:pageRange,prism:doi,citedby-count,openaccess")
    url = BASE + "/search/scopus?" + urllib.parse.urlencode(
        {"query": a.query, "count": str(a.count), "field": fields})
    code, body = _get(url)
    if code != 200:
        _fail("search", code, body)
    d = json.loads(body).get("search-results", {})
    keys = ["dc:title", "dc:creator", "prism:coverDate", "prism:publicationName",
            "prism:volume", "prism:pageRange", "prism:doi", "citedby-count", "openaccess"]
    out = {"total": d.get("opensearch:totalResults"),
           "entries": [{k: e.get(k) for k in keys} for e in (d.get("entry") or [])]}
    print(json.dumps(out, indent=2, ensure_ascii=False))


# ---- abstract ----
def _idkind(ident):
    if "/" in ident:
        return "doi"
    if ident.isdigit():
        return "scopus_id"
    return "pii"


def cmd_abstract(a):
    kind = _idkind(a.id)
    url = (f"{BASE}/abstract/{kind}/{urllib.parse.quote(a.id, safe='')}"
           "?field=dc:title,dc:description,authors,prism:coverDate,"
           "prism:publicationName,prism:doi,citedby-count")
    code, body = _get(url)
    if code != 200:
        _fail("abstract", code, body)
    r = json.loads(body).get("abstracts-retrieval-response", {})
    cd = r.get("coredata", {}) if isinstance(r, dict) else {}
    desc = cd.get("dc:description")
    if not desc:
        try:
            ab = r["item"]["bibrecord"]["head"]["abstracts"]
            desc = ab if isinstance(ab, str) else json.dumps(ab)
        except Exception:
            desc = None
    print(json.dumps({
        "title": cd.get("dc:title"), "doi": cd.get("prism:doi"),
        "date": cd.get("prism:coverDate"), "venue": cd.get("prism:publicationName"),
        "citedby": cd.get("citedby-count"), "abstract": desc,
    }, indent=2, ensure_ascii=False))


# ---- fulltext ----
def cmd_fulltext(a):
    kind = "doi" if "/" in a.id else "pii"
    url = f"{BASE}/article/{kind}/{urllib.parse.quote(a.id, safe='')}"
    code, body = _get(url)
    if code != 200:
        _fail("fulltext", code, body,
              extra=f"Fallback: `scopus.py abstract {a.id}` for the abstract, or `scopus.py open {a.id}` for an access link.")
    d = json.loads(body).get("full-text-retrieval-response", {})
    text = d.get("originalText")
    if not isinstance(text, str):
        text = (d.get("coredata", {}) or {}).get("dc:description", "") or ""
    if a.section:
        m = re.search(re.escape(a.section), text, re.I)
        if m:
            start = m.start()
            nxt = re.search(r"\n[A-Z][A-Za-z0-9 ]{2,40}\n", text[start + 60:])
            end = start + 60 + nxt.start() if nxt else min(len(text), start + 8000)
            text = text[start:end]
        else:
            sys.stderr.write(f"(section '{a.section}' not found; returning document head)\n")
            text = text[:8000]
    print(text[:a.max])


# ---- open ----
KY_RESOLVER = "https://tt2mx4dc7s.search.serialssolutions.com/?url_ver=Z39.88-2004&rft_id=info:doi/"
KY_EZPROXY = "https://kyoto-u.idm.oclc.org/login?url=https://doi.org/"


def cmd_open(a):
    enc = urllib.parse.quote(a.doi, safe="")
    oa = title = None
    url = BASE + "/search/scopus?" + urllib.parse.urlencode(
        {"query": f"DOI({a.doi})", "field": "openaccess,prism:doi,dc:title", "count": "1"})
    code, body = _get(url)
    if code == 200:
        e = (json.loads(body).get("search-results", {}).get("entry") or [{}])[0]
        oa, title = e.get("openaccess"), e.get("dc:title")
    print(json.dumps({
        "doi": a.doi, "title": title, "scopus_openaccess": oa,
        "doi_url": "https://doi.org/" + enc,
        "kyoto_resolver": KY_RESOLVER + enc,
        "kyoto_ezproxy": KY_EZPROXY + enc,
    }, indent=2, ensure_ascii=False))


def main():
    p = argparse.ArgumentParser(prog="scopus.py")
    sub = p.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("search"); s.add_argument("query"); s.add_argument("--count", type=int, default=10); s.add_argument("--field", default=None); s.set_defaults(fn=cmd_search)
    s = sub.add_parser("abstract"); s.add_argument("id"); s.set_defaults(fn=cmd_abstract)
    s = sub.add_parser("fulltext"); s.add_argument("id"); s.add_argument("--section", default=None); s.add_argument("--max", type=int, default=20000); s.set_defaults(fn=cmd_fulltext)
    s = sub.add_parser("open"); s.add_argument("doi"); s.set_defaults(fn=cmd_open)
    a = p.parse_args()
    a.fn(a)


if __name__ == "__main__":
    main()

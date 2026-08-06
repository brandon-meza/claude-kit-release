---
name: scopus-research
description: Query Elsevier/Scopus from the CLI - search (citation-weighted metadata), abstract, full text (when entitled), and open-access/Kyoto link resolution. This is the retrieval backend that /deep-dive routes through for Stages 3-4. Use when you need Scopus citation counts, a paper's abstract, a specific full-text section, or an access route for a DOI/PII.
---

# scopus-research

A thin, compliant client over the Elsevier Content APIs. Auth comes from `ELSEVIER_API_KEY`
(and optional `ELSEVIER_INSTTOKEN`) in the environment, falling back to `~/.bashrc` so it works
even in a session that did not inherit the export. The key and token are never printed - they are
only sent as request headers.

Metadata and citation weights work with the key alone. Full text (ScienceDirect) needs entitlement
(an INSTTOKEN, or an on-campus / IP-authorized network); otherwise it returns 403 and you fall back
to the abstract plus an access link.

## Usage

Run the client (the skill directory is the folder containing this file):

```
python3 <skill-dir>/scopus.py <subcommand> ...
```

Absolute path on this machine:
`python3 ~/.claude/skills/scopus-research/scopus.py <subcommand> ...`

### Subcommands

- **search** `"<query>" [--count N] [--field <csv>]`
  Scopus Search API. Returns, per hit: title, first author, date, venue, volume, pages, DOI,
  **citedby-count**, openaccess. Use Scopus query syntax:
  `DOI(10.1021/acs.chemrev.0c00119)`, `TITLE("mixed matrix membrane")`,
  `AUTHOR-NAME(Krishna) AND PUBYEAR = 2008`, boolean `AND`/`OR`.
  Example: `scopus.py search 'TITLE-ABS-KEY(TICA gas diffusion MOF)' --count 15`

- **abstract** `<doi|pii|scopus_id>`
  Abstract Retrieval API. Title, venue, citedby-count, and the abstract text.
  Example: `scopus.py abstract 10.1002/prot.340110305`

- **fulltext** `<doi|pii> [--section NAME] [--max N]`
  ScienceDirect full text (Elsevier-published content only; needs entitlement). `--section`
  extracts just the named section instead of the whole article. On 403 it prints the fallback
  hint (use `abstract` or `open`).
  Example: `scopus.py fulltext S0010854517303272 --section Methods`

- **open** `<doi>`
  Resolve access without fetching: Scopus open-access flag + the DOI URL + Kyoto resolver +
  Kyoto EZproxy links. You (or the user) open these; the tool never navigates behind the proxy.
  Example: `scopus.py open 10.1039/c2cs15284c`

## Auth setup

```
export ELSEVIER_API_KEY="YOUR_KEY"        # put ABOVE the interactive guard in ~/.bashrc
export ELSEVIER_INSTTOKEN="YOUR_TOKEN"    # optional; unlocks off-campus full text
```

Add the export near the top of `~/.bashrc` (above the `case $- in ... *) return;; esac` guard) and
launch `claude` from a terminal that sourced it, so the process inherits it. The script also reads
`~/.bashrc` directly as a fallback.

## Compliance (mirrors /deep-dive hard rules)

- API only. One paper at a time. Never bulk-download, never scrape logged-in publisher pages, and
  never fetch behind the EZproxy - for link-only papers, hand the user the `open` links.
- The API key / INSTTOKEN are secrets: never echo them, never write them to logs or commits.

## HTTP status guide

`200` ok - `401` key rejected - `402` paywalled (no entitlement) - `403` not entitled from this
host (set INSTTOKEN or use an entitled IP) - `404` bad id - `429` rate-limited (wait ~30s).

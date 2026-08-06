# Lessons log

Dated, one-line lessons from real polishing passes. Append here as the skill is used
(see `SKILL.md` step 6) -- that accrual is what makes the skill improve.

**Public seed.** The maintainer's working copy of this file is not published: its entries
were tied to manuscripts under review and carried unpublished numbers and collaborator
data. Lessons are ported here individually once the underlying work is public.

Format: `- YYYY-MM-DD - <the craft lesson, stated so it transfers to any manuscript>`

- 2026-07-21 - Prose pasted from a rendered PDF carries invisible Unicode (subscripts,
  U+2212 minus, en-dashes) that is a *fatal* LaTeX compile error. Scan the render path
  before polishing, and note that the rule INVERTS for HTML targets, where literal
  Unicode is correct and `&` must become `&amp;`.
- 2026-07-30 - A term is banned for ONE idea, not as a string. List a word's senses
  before sweeping, and never bulk-replace across a generator script -- a blind pass can
  rewrite an identifier into a syntax error.
- 2026-08-01 - A figure-first opener makes an unsupported claim *look* rigorous. Check
  the named panel actually contains the cited analysis.

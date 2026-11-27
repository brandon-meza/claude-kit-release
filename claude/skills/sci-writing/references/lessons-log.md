# Lessons log

Dated, one-line lessons from real polishing passes. Append here as the skill is used
(see `SKILL.md` step 7) -- that accrual is what makes the skill improve.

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
- 2026-08-21 - Merging a co-author's rewrite of an older draft: a two-way diff cannot say
  WHO changed a sentence. Find the common ancestor and merge three-way against it, at
  sentence level, matching sentences globally (co-authors move text). Strip LaTeX comments
  before any text check, and guard both directions: your corrections survived, and theirs did.
- 2026-09-28 - The figure-first opener is retired as the default. Claim first, figure in a
  trailing parenthetical; keep figure-first only for a genuine observation beat.
- 2026-09-28 - Define a formula-based descriptor also by what a large value means, what a
  small value means, and what it is not, in the reader's own vocabulary.

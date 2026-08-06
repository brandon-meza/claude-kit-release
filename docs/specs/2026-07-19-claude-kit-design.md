# claude-kit — design spec (2026-07-19)

## Goal
Turn the "adopt" recommendations from the session-insights analysis into installed, reusable
Claude Code + Codex configuration, filtered to items with ≥90% confidence of continued use given
Brandon's computational-chemistry research, installed globally, kept low-context, and triggered by
his own vocabulary — without touching the separate research project.

## Architecture
Git repo at `<workspace>/`, symlinked into `~/.claude` (source of truth, versioned,
pushable). Progressive disclosure: always-loaded surface is tiny (`rules.md`); procedures live in
per-skill `references/` read only on trigger.

## Components
1. **Skills** (`claude/skills/*`, symlinked to `~/.claude/skills`): `validate`, `handoff`,
   `resume`, `ultraplan`. Each: a lean `SKILL.md` (triggers-only description) + `references/`.
2. **Rules** (`claude/rules.md`): R1–R7 + word→skill map, `@import`ed into `~/.claude/CLAUDE.md`.
3. **Hooks** (`claude/hooks/*.py`, PostToolUse Edit|Write, non-blocking): `encoding-lint` (R6),
   `merge-guard` (_x/_y). Emit `additionalContext` so Claude fixes hazards pre-compile.
4. **Codex mirror** (`codex/AGENTS.md`, symlinked to `~/.codex/AGENTS.md`): rules + validation
   checklist inline, since Codex can't read `~/.claude` skills.
5. **install.sh**: idempotent; symlinks, `@import`, settings.json hook-merge (with backups),
   AGENTS.md link.

## Data flow
Session start → `~/.claude/CLAUDE.md` imports `rules.md` (always loaded). User says a trigger word →
matching skill loads its `SKILL.md`, reads `references/*` as needed. Edit/Write → hooks lint the
file and feed `additionalContext`. Codex reads `AGENTS.md` independently.

## Design decisions
- Symlink (not copy) install → single source of truth, live updates.
- `@import` (not inlined rules) → kit owns the content; verified supported (max depth 4, one-time
  approval on first external import).
- `/goal` → folded into R2 + built-in `/loop` (thin language evidence). `env-capture` → project-local.
- Hooks warn, never block (PostToolUse is post-hoc; blocking adds no value, friction does).

## Out of scope (roadmap in CONTEXT.md)
Self-validating campaign orchestrator; parallel publication pipeline; test-driven analysis loop.

## Verification
- Structural: skills resolve through symlinks; `SKILL.md` frontmatter valid; rules imported.
- Functional: hooks flag a planted `\&`/non-ASCII and a `_x` column; `/validate` content makes a
  fresh agent run the checks instead of accepting a "passed" gate.
- Isolation: nothing written under `<workspace>/`.

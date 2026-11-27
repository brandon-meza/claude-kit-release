# claude-kit

Research conventions for a coding agent, packaged so they load in every project.

I use coding agents ([Claude Code](https://claude.com/claude-code) and Codex) for computational-chemistry
work: molecular dynamics, quantum chemistry, data pipelines and manuscripts. An agent can finish a step and
report it as done while the result is still wrong. This kit holds the rules and checks I use against that:
nine skills, two hooks that run on every edit, an installer, and the same rules mirrored for Codex.

**Main rule:** a passing automated gate is not proof of correctness. "Validated" means checked against
the live data, not "the step completed".

## What is inside

| Part | Where | What it does |
|---|---|---|
| Rules R1–R7 | `claude/rules.md` | Short working rules, loaded in every session via one `@import`, plus a "your words → skill" map |
| 9 skills | `claude/skills/<name>/` | Procedures loaded only when a skill is triggered (table below) |
| 2 hooks | `claude/hooks/` | Run after every `Edit`/`Write`; on a finding they return a warning to the agent as structured context. They never block an edit |
| Installer | `install.sh` | One command; safe to run again; backs up the settings files before it edits them |
| Status line | `claude/statusline-command.sh` | Two-line status line: model, effort, context, usage meter, reset time |
| Codex mirror | `codex/AGENTS.md` | The same rules and validation checklist, inline, for Codex |

### Skills

| Skill | Use it when | What it does |
|---|---|---|
| `validate` | about to call a result "validated", "verified" or "done"; accepting an automated gate | Asserts against the live data: referenced columns exist, filters reach every downstream step, box size within 2× of expected, the right parser per file type, inputs on disk, controls truly randomized, acceptance count equals schema width |
| `ultraplan` | a new multi-stage analysis or simulation arc | A full plan with an acceptance test for each stage, before any edit |
| `ideate` | an open research problem or a stuck result | Gated stages: frame against the literature, restate the goal as one measurable target, generate candidates, rank them by novelty (or evidence, with `--robust`), feasibility on disk and fit to the target |
| `handoff` | pausing, checkpointing, packaging runs for HPC | Writes a dated, append-only project record and a reload prompt |
| `resume` | returning to a project | Rebuilds state from the record, memory, plans and what is on disk; one paragraph and one next action |
| `collab-align` | a collaborator sends a manuscript, notes or a revision | Diffs versions, extracts their explicit asks, checks what can be run, pilots the crux with a negative control, then packages the result for their paper |
| `sci-writing` | polishing a manuscript or answering reviewers | Controlled vocabulary, no intensifiers or metaphors, claim first with the figure in brackets, three-way merge of a co-author's rewrite, point-by-point response checks |
| `poster-build` | a print-ready A0/A1 poster built from analysis scripts | LaTeX poster kit with figure builders and a table that ties every number to the analysis |
| `scopus-research` | citation counts, abstracts or full-text sections | Command-line Scopus client; reads your own `ELSEVIER_API_KEY` |

### Hooks

| Hook | Files | Warns on |
|---|---|---|
| `encoding-lint.py` | `.tex`, `.sty`, `.py` | Non-ASCII characters (smart quotes, look-alike letters); in Python, `\&` in strings (a literal backslash in matplotlib) and f-strings with LaTeX braces |
| `merge-guard.py` | `.py`, `.ipynb` | Column names ending `_x`/`_y`: leaked pandas merge suffixes, a sign of a join on the wrong keys |

To test a hook by hand, give it the JSON it expects on stdin:
```bash
echo '{"tool_input":{"file_path":"/abs/path/to/file.py"}}' | python3 claude/hooks/encoding-lint.py
```

## Install

```bash
git clone https://github.com/brandon-meza/claude-kit-release.git claude-kit
cd claude-kit && bash install.sh
```

The installer:
- symlinks every skill into `~/.claude/skills`;
- adds one `@import` of `claude/rules.md` to `~/.claude/CLAUDE.md`;
- merges the two hooks into `~/.claude/settings.json`;
- links the status line and registers it, but only if you have none;
- links `codex/AGENTS.md` to `~/.codex/AGENTS.md`.

It makes timestamped `.bak` copies of `CLAUDE.md`, `settings.json` and any existing status-line file
before changing them. In the next session, accept the one-time import approval. Because everything is
linked, a `git pull` updates every project; re-run `install.sh` only after adding a skill.

## Layout

```
claude/rules.md                    R1–R7 + "your words → skill" map (the only always-loaded file)
claude/skills/<name>/SKILL.md      trigger description + short procedure
claude/skills/<name>/references/   detail, read only when the skill runs
claude/hooks/                      encoding-lint.py, merge-guard.py (non-blocking)
claude/statusline-command.sh       status line
codex/AGENTS.md                    Codex mirror: rules + validation checklist inline
docs/hpc-statusline.md             status line variant for HPC nodes, with a budget cap
docs/specs/                        design specs for roadmap items (written, not built)
CONTEXT.md                         why the kit exists, decisions, roadmap
```

## Design

- **Small always-loaded footprint.** Only `rules.md` is loaded in every session. Each skill reads its
  `references/` only when it runs.
- **Triggers use words already in use.** A skill's `description` lists the phrases that should start it.
- **Hooks warn; they do not block.** A hook adds context for the agent and always exits 0.
- **One rule set, two agents.** `claude/rules.md` and `codex/AGENTS.md` carry the same R1–R7 and are
  changed together.

## Codex

Codex cannot read `~/.claude/skills`, so `codex/AGENTS.md` repeats the rules and the validation checklist
inline. Codex merges `AGENTS.md` files: the global `~/.codex/AGENTS.md` is the base layer, and any
`AGENTS.md` from the git root down to the working directory layers on top. The installer links only the
global file and never touches project-level `AGENTS.md` files. Codex behaviour belongs in `AGENTS.md`, not
in `~/.codex/rules/`, which is a command-approval allowlist.

## Limits

- This is a personal kit, written for my own projects. Some triggers and examples come from my research.
- Some skills point to tools that are not in this kit (for example a `/deep-dive` literature skill, a
  brainstorming skill or a sequential-thinking MCP server).
- There is no test suite. The hooks have been tested by hand only.
- I have not measured how often the hooks or the validation gate catch an error.

## Provenance

The rules and checks are my own working conventions, drawn from problems in my research projects. I
developed the kit with a coding agent, which wrote much of the packaging and code.

## Citation and licence

MIT licence. Citation metadata is in `CITATION.cff`.

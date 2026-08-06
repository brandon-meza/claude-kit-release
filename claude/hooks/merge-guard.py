#!/usr/bin/env python3
"""PostToolUse (Edit|Write) hook: warn on leaked pandas merge suffixes (the nb06 _x/_y bug).

Non-blocking: reads the hook JSON on stdin, and on a hit emits
hookSpecificOutput.additionalContext so Claude checks the join keys.
"""
import sys, json, re, os

try:
    d = json.load(sys.stdin)
except Exception:
    sys.exit(0)

f = (d.get("tool_input") or {}).get("file_path", "")
if not f or not os.path.isfile(f) or not f.endswith((".py", ".ipynb")):
    sys.exit(0)

try:
    txt = open(f, encoding="utf-8", errors="replace").read()
except Exception:
    sys.exit(0)

issues = []
if re.search(r"""_(x|y)['"\]]""", txt):          # column refs like foo_x' / foo_y"
    issues.append("column names ending _x/_y — likely leaked pandas merge suffixes; "
                  "set explicit suffixes= and rename")
if re.search(r"\.merge\((?![^)]*suffixes=)", txt):  # merge without explicit suffixes=
    issues.append(".merge( without an explicit suffixes= — collisions become silent _x/_y")

if not issues:
    sys.exit(0)

msg = "merge-guard on %s: %s." % (os.path.basename(f), "; ".join(issues))
print(json.dumps({"hookSpecificOutput": {
    "hookEventName": "PostToolUse", "additionalContext": msg}}))
sys.exit(0)

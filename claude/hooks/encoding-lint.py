#!/usr/bin/env python3
"""PostToolUse (Edit|Write) hook: warn on LaTeX/matplotlib encoding hazards (rule R6).

Non-blocking: reads the hook JSON on stdin, and on a hit emits
hookSpecificOutput.additionalContext so Claude notices and fixes it before compiling.
"""
import sys, json, re, os

try:
    d = json.load(sys.stdin)
except Exception:
    sys.exit(0)

f = (d.get("tool_input") or {}).get("file_path", "")
if not f or not os.path.isfile(f) or not f.endswith((".tex", ".sty", ".py")):
    sys.exit(0)

try:
    txt = open(f, encoding="utf-8", errors="replace").read()
except Exception:
    sys.exit(0)

issues = []
if re.search(r"[^\x00-\x7F]", txt):
    issues.append("non-ASCII characters (possible Cyrillic autocorrect or smart quotes)")
if f.endswith(".py"):
    if re.search(r"\\&", txt):
        issues.append(r"'\&' in a Python string renders a literal backslash in matplotlib "
                      "— use '&' or a raw/mathtext label")
    if re.search(r"""f["'][^"']*\\[A-Za-z]+\{""", txt):
        issues.append("f-string containing LaTeX braces — brace-collision risk "
                      "('{{}}' literal vs '{expr}')")

if not issues:
    sys.exit(0)

msg = "encoding-lint on %s: %s. Fix before compiling (rule R6)." % (
    os.path.basename(f), "; ".join(issues))
print(json.dumps({"hookSpecificOutput": {
    "hookEventName": "PostToolUse", "additionalContext": msg}}))
sys.exit(0)

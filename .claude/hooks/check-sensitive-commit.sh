#!/bin/bash
# PreToolUse backstop for `git commit` in this repo: blocks the commit if the staged
# diff's added lines contain academically/professionally sensitive content that per
# CLAUDE.md and standing memory belongs in the private repo, not here.
#
# Categories checked:
#   - individual letter grades in parens, GPA language, credits-in-residence figures
#   - salary/compensation figures (currency or number paired with salary-specific wording)
#   - an optional external pattern list maintained in the private repo (email address,
#     employer/contact names, etc.) — never written into this script, so nothing
#     sensitive is hardcoded into a file that lives in the public repo

cd /Users/elirucker/development/goal-tracking || exit 0

diff=$(git diff --cached -U0 -- . ':(exclude).claude/**' 2>/dev/null)
added_lines=$(printf '%s\n' "$diff" | grep -E '^\+' | grep -Ev '^\+\+\+')

hits=()

grade_match=$(printf '%s\n' "$added_lines" | grep -nE '\([ABCDF][+-]?\)')
[ -n "$grade_match" ] && hits+=("a letter grade in parens")

gpa_match=$(printf '%s\n' "$added_lines" | grep -niE 'gpa')
[ -n "$gpa_match" ] && hits+=("GPA language")

residence_match=$(printf '%s\n' "$added_lines" | grep -niE 'credits in residence')
[ -n "$residence_match" ] && hits+=("a credits-in-residence figure")

salary_lines=$(printf '%s\n' "$added_lines" | grep -niE 'salary|compensation|negotiation floor|aspirational target')
salary_match=$(printf '%s\n' "$salary_lines" | grep -E '[€$][[:space:]]?[0-9]|[0-9][0-9,]*[[:space:]]?[kK]\b|\b(EUR|USD|GBP)\b')
[ -n "$salary_match" ] && hits+=("a salary/compensation figure")

pattern_file="/Users/elirucker/development/goal-tracking-private/.sensitive-patterns"
if [ -f "$pattern_file" ] && [ -s "$pattern_file" ]; then
  external_match=$(printf '%s\n' "$added_lines" | grep -niEf "$pattern_file")
  [ -n "$external_match" ] && hits+=("a term on your private sensitive-terms list")
fi

if [ "${#hits[@]}" -gt 0 ]; then
  joined=$(printf '%s, ' "${hits[@]}")
  joined="${joined%, }"
  reason="Blocked: staged diff appears to contain ${joined}. Per CLAUDE.md, this belongs in the private repo (goal-tracking-private), not the public goal-tracking repo. Review the diff, move anything sensitive to the private repo, then re-stage and retry the commit."
  jq -n --arg reason "$reason" '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $reason}}'
  exit 0
fi

exit 0

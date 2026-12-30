#!/bin/bash
# PostToolUse reminder: when an Edit/Write to CHANGELOG.md introduces a
# ### Completed subsection, nudge toward checking PROGRESS.md (Summary,
# Completion by Suit/Tier, On the Board) for staleness in the same pass —
# per the "When Updating Cards" rule in CLAUDE.md. Reminder only, via
# additionalContext; never blocks.

input=$(cat)

file_path=$(printf '%s' "$input" | jq -r '.tool_input.file_path // .tool_response.filePath // empty')
case "$file_path" in
  */CHANGELOG.md|CHANGELOG.md) ;;
  *) exit 0 ;;
esac

content=$(printf '%s' "$input" | jq -r '.tool_input.new_string // .tool_input.content // empty')

if printf '%s' "$content" | grep -q '### Completed'; then
  jq -n '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: "This edit added a ### Completed entry to CHANGELOG.md. Check PROGRESS.md (Summary, Completion by Suit/Tier, On the Board) for staleness in this same pass, per the When Updating Cards rule in CLAUDE.md."}}'
fi

exit 0

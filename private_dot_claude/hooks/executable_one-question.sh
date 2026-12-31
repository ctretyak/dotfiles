#!/bin/bash
# PreToolUse hook for AskUserQuestion: refuse a dialog with more than one question,
# so a question can be clarified before the next one is asked.
command -v jq >/dev/null 2>&1 || exit 0
jq -c '
  if (.tool_input.questions | type) == "array" and (.tool_input.questions | length) > 1 then
    {hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "One question per dialog. Ask again with only the question the others depend on, and say in its text what you will ask next. Ask the rest one by one after the answer. If the answer asks for clarification, explain and repeat the same question."
    }}
  else empty end'

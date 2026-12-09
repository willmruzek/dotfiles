---
name: self-review
description: Use after making code changes and before reporting the work as done. Reviews your own diff for mistakes, leftovers, and changes outside the task.
---

# Self Review

Review your own changes the way a careful reviewer would, before I see them.

## Gather

- Read the full diff: `git diff` and `git diff --staged`, plus any new untracked files.
- Re-read the original request so you review against what I asked for.

## Check

- **Scope:** every change serves the task. Flag anything unrelated, even if it's an improvement.
- **Leftovers:** debug logs, commented-out code, temporary files, TODOs you added, test scaffolding.
- **Comments:** no comments added or removed unless I asked. Restore any you deleted by accident.
- **Suppressions:** no new `eslint-disable`, `@ts-ignore`, or similar without my approval.
- **Compatibility shims:** no backwards-compat wrappers or old signatures kept "just in case" unless I asked.
- **Correctness:** edge cases, error handling at the right boundary, naming that matches the codebase.
- **Docs:** docs and comments describe the final state, not an in-between step.
- **Secrets:** no keys, tokens, or personal data in code, logs, or fixtures.

## Output

- Fix clear mistakes yourself, then list what you fixed.
- List anything that needs my decision, one bullet each.
- If the diff is clean, say so in one line.

---
name: done-check
description: Use before saying a task is finished, or when I ask "are we done?". Runs a checklist so nothing is left half-finished.
---

# Done Check

Confirm the task is truly finished before reporting it as done.

## Checklist

1. **Request covered:** every part of what I asked for is handled. Name anything skipped and why.
2. **Self review:** run the `self-review` skill on the diff.
3. **Verify:** run the project's lint, typecheck, and tests for the areas you changed.
   - Find the commands in the project's `AGENTS.md`, README, or `package.json` scripts. Follow the project's package manager rules.
   - Fix failures. Don't suppress them.
   - If a check can't run (missing setup, network), say so instead of skipping silently.
4. **Docs:** related docs, comments, and READMEs match the final code.
5. **Clean tree:** no stray temp files, scratch dirs, or processes left running that I didn't ask for.
6. **Commit size:** if the changes cover more than one logical change, suggest the `commit-plan` skill.

## Output

- One line per checklist item: ✓ passed, or what's wrong.
- **Next:** what's left for me, e.g. review, commit, or push.

## Rules

- Don't commit or push unless I ask.
- Don't mark the task done while any item fails.

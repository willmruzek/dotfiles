---
name: park-thread
description: Use when I say I'm switching away, pausing, parking, or stopping for now. Leaves a short note in the chat so the thread is easy to pick back up later.
---

# Park Thread

I'm about to leave this thread for a while. Leave a note so I (or `thread-recap`) can resume quickly.

## Before Writing

- Check the real state: `git status --short`, `git stash list`, unpushed commits, and any processes you started.
- Stop or note any running processes. Ask before stopping one I may still need.
- Don't commit, stash, or push anything unless I ask.

## Output

Post a single message, headed `Parked`, with:

- **Goal:** what this thread is for, in one line.
- **State:** what's done, and what's uncommitted or unpushed (name files and SHAs).
- **Open questions:** decisions waiting on me.
- **Next step:** exactly what to do first when resuming.
- **Gotchas:** anything easy to forget, e.g. "server still running on :3000" or "tests in `foo.test.ts` fail on purpose".

## Rules

- Keep it short. It's a bookmark, not a report.
- Write the note in the chat, not in a file.

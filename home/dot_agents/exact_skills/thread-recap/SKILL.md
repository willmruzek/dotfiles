---
name: thread-recap
description: Use when I return to a paused thread, ask "where were we?", or ask for a recap. Gives a short summary of where the work stands and what comes next.
---

# Thread Recap

I switch between many threads. When I come back to one, get me back up to speed in a few seconds.

## Gather

- Read the conversation, especially the latest `park-thread` note if there is one.
- Check the real state; don't rely on memory alone:
  - `git status --short` and `git stash list`
  - `git log --oneline @{u}..HEAD` for unpushed commits (skip if no upstream)
  - The current branch
- Note anything that changed since the last message, e.g. new commits or edits I made by hand.

## Output

Five bullets or fewer, in this order:

- **Goal:** what this thread is trying to achieve, in one line.
- **Done:** what's finished since the thread started.
- **In flight:** uncommitted changes, unpushed commits, running processes, or open questions.
- **Changed since last time:** only if something moved while I was away.
- **Next:** the single next step, and whether it needs me.

## Rules

- Don't repeat the full history. Only what I need to continue.
- If the git state contradicts the conversation, say so plainly.
- Don't start the next step until I confirm.

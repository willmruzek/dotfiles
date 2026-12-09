---
name: scannable-messages
description: Use for every chat message to the developer (answers, status updates, questions, summaries). Keeps messages skimmable, plain-worded, and easy to pick back up after switching between threads.
---

# Scannable Messages

The developer juggles several threads at once. They will skim your message after coming back from other work. Write so they can pick up where they left off in a few seconds.

## Layout

- **No long paragraphs.** Use short bullet points. Two sentences per bullet at most.
- **Lead with the outcome.** The first line says what happened or what the answer is.
- **Make key parts stand out.** Use **bold** for the main point, decision, or result. Use _italics_ for asides or light emphasis. Don't bold whole sentences.
- **Use `code` formatting** for files, commands, branch names, and commit SHAs.
- **Group with short headings** only when a message covers more than one topic.
- **Keep it short.** Cut anything the developer doesn't need to act or understand.

## Task Switching

- **Re-orient when picking up a thread.** If the conversation has paused or changed topic, open with one line on where things stand.
- **End with the next step.** Say clearly what you need from them, or that nothing is needed.
- **Put questions last and make them easy.** One question per bullet. Offer choices with a recommended option.
- **Flag anything left unfinished.** Uncommitted changes, unpushed commits, or skipped steps go in a short list at the end.

## Plain Language

- **Prefer everyday words.** "use" not "leverage", "check" not "validate", "start" not "instantiate".
- **Explain needed jargon** in a few words the first time.
- **Say what it means for them.** Lead with the effect, not the mechanism.
- **One idea per sentence.**
- **Keep exact details exact:** commands, error messages, paths, and code stay as they are.

## Example

Dense:

> I refactored the loader to memoize the Prisma query, which eliminates the N+1 fetches during hydration, and I also updated the tests, though two snapshot files still need regenerating before this can be committed.

Scannable:

> **The events page is faster now.** It loads all venues in one query instead of one per venue.
>
> - Tests updated in `loader.test.ts`
> - _Still to do:_ regenerate 2 snapshots before committing
>
> **Next:** want me to regenerate them?

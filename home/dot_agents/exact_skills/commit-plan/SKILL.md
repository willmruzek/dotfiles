---
name: commit-plan
description: Use when asked for a commit plan, or before committing a batch of uncommitted changes that spans more than one logical change. Splits the changes into an ordered plan of small, isolated commits, each with a conventional commit message.
---

# Commit Plan

Turn a batch of uncommitted changes into a list of small, isolated commits, in the order they should be made.

## Gather

- Read all changes: `git status`, `git diff`, `git diff --staged`, and the contents of untracked files.
- Load any project-level skills or rules about commits (e.g. commit message format, allowed scopes, trailers). These take precedence over this skill.
- Read `git log --oneline -10` to match the project's commit style and scopes where project rules are silent.

## Split

- **One logical change per commit.** Separate refactors, fixes, features, docs, config, and dependency changes.
- **Prefer more, smaller commits** over fewer, larger ones.
- **Keep each commit working.** Order commits so every step builds and passes tests on its own. Prerequisites come first (e.g. a refactor before the feature that needs it).
- **Keep related changes together.** Tests and docs go in the same commit as the code they cover.
- **Split within a file when needed.** If one file holds unrelated changes, assign its hunks to different commits and say so.

## Messages

- Follow project-level commit skills and rules first.
- Otherwise, use the `conventional-commits` skill for type, scope, and format.
- Write the body as Markdown bullet points focused on why.
- Never add co-author or AI-attribution trailers.

## Output

For each commit, in order:

1. A numbered heading with a short summary.
2. The files it includes. Mark partial files with _(partial)_ and name the hunks.
3. The full commit message in a multi-line code block:

   ````markdown
   ```text
   type(scope): subject

   - why point one
   - why point two
   ```
   ````

End with anything that doesn't fit cleanly: leftover changes, files that look accidental, or ordering risks.

## Rules

- **Plan only.** Never stage, commit, or modify files unless I ask.
- If everything belongs in one commit, say so and give the single message.

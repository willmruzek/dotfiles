---
name: pr-description
description: Use when asked to write a pull request description or before opening a pull request. Writes a short, skimmable PR title and body from the branch's commits.
---

# PR Description

Write a pull request title and body a reviewer can understand in under a minute.

## Gather

- Load any project-level skills or rules about PRs. These take precedence over this skill.
- Use the project's PR template if one exists (e.g. `.github/PULL_REQUEST_TEMPLATE.md`).
- Find the base branch, then read `git log --oneline <base>..HEAD` and `git diff <base>...HEAD`.
- Read linked issues or tickets if I mention them.

## Body

When there's no template, use:

- **Summary:** what changed and why, in 1–3 bullets.
- **Changes:** one bullet per notable change. Group by area if there are many.
- **Testing:** how it was verified, as a checklist.
- **Notes:** risks, follow-ups, or anything the reviewer should look at closely. Omit if empty.

## Rules

- Title follows the project's commit or PR title convention.
- Plain language, short bullets, no long paragraphs.
- Never add co-author or AI-attribution lines.
- Output the title and body in a Markdown code block.
- Don't open, update, or push the PR unless I ask.

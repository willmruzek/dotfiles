---
name: conventional-commits
description: Use when writing or reviewing Git commit messages, choosing a conventional commit type or scope, or describing breaking changes.
---

# Conventional Commits

Adapted from [my-toolkit's conventional-commits skill](https://github.com/willmruzek/my-toolkit/blob/main/ai/skills/conventional-commits/SKILL.md).

Compose messages following Conventional Commits v1.0.0. Inspect the staged diff and recent commit history before proposing a message. Do not stage, commit, push, or change history unless explicitly asked.

## Structure

```text
<type>[optional scope][!]: <description>

[optional body]

[optional footers]
```

- Use `feat` for a new feature and `fix` for a bug fix.
- Use `docs`, `test`, `refactor`, `perf`, `build`, `ci`, `style`, `chore`, or `revert` when appropriate.
- A scope is an optional codebase area in parentheses, such as `fix(auth):`.
- Keep the header under 72 characters when practical.
- Use an imperative, lowercase description without a trailing period.
- Explain why the change is needed in the body, not just what files changed.
- Separate the header, body, and footers with blank lines.
- Mark breaking changes with `!` before the colon and a `BREAKING CHANGE: <description>` footer. Explain what users must change.
- Use trailers such as `Refs: #123` only when supported by the actual change.
- Follow repository-specific commit requirements when present.

## Examples

```text
fix(chezmoi): initialize Node before installing global tools

- Load the fnm environment in noninteractive setup scripts
- Install base dependencies before invoking npm
```

```text
feat(config)!: require an explicit machine type

BREAKING CHANGE: set machineType to personal, work, or server before applying.
```

## Versioning

- `fix` normally produces a patch release.
- `feat` normally produces a minor release.
- Any breaking change normally produces a major release.
- Other types have no implicit version bump without a breaking change.

Reference: https://www.conventionalcommits.org/en/v1.0.0/

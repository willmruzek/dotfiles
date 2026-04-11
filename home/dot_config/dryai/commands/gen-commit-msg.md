---
name: gen-commit-msg
description: Generate a conventional commit message from the current staged git changes by inspecting git diff --staged.

cursor:
  disable-model-invocation: true
---

# Generate Commit Message

Generate a commit message for the staged changes in git.

## Format

```text
<type>(<scope>): <subject>

<optional body: wrap at 72 chars>
```

**Type** (required): `fix`, `feat`, `chore`, `ci`, `docs`, `style`, `refactor`, `perf`, `test`

**Scope** (optional): Module, component, or area affected (e.g., `eslint`, `auth`, `api`)

**Subject**: Max ~50 chars total, imperative mood

## Rules

1. **Type**: Choose the most specific type for the change
2. **Scope**: Include when the change is localized to a specific area
3. **Subject**: Concise summary of _why_, not _what_. Imperative mood ("add" not "added").
4. **Body** (if needed): Explain motivation, context, or trade-offs. Wrap at 72 characters.
5. **Focus on intent**: Describe the purpose, not the mechanics.

## Examples

Simple:

```text
refactor(eslint): enforce node: prefix for built-ins
```

With scope and body:

```text
fix(restore): handle edge cases in binding groups

The previous implementation failed when bindings had identical
keys but different when-clauses. Now groups bindings by key
before processing to maintain correct ordering.
```

Without scope:

```text
docs: update README with migration instructions
```

## Task

1. Run `git diff --staged` to read the actual staged changes — do not
   rely on conversation history. Changes may have been made manually
   outside of this session.
2. Identify the primary intent/purpose
3. Write a commit message following the format above
4. Output only the commit message in a markdown code block

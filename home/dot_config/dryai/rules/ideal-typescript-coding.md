---
description: Strict TypeScript rules that ban type casts and any, and require structural refactors for safe typing.
copilot:
  applyTo: '**/*.ts, **/*.tsx'
---

# Strict TypeScript Rules

Treat the rules below as hard requirements, not preferences.

1. Avoid type casts at all costs.
2. Avoid using `any` at all costs.
3. If you confidently think casts or `any` are unavoidable, treat that as a structural issue first and refactor the types, API boundaries, or data flow to keep strict typing.
4. Do not give up early on typing problems. Keep iterating toward a fully typed solution.
5. Follow lint errors and fix them. Do not ignore, suppress, or bypass lint rules to make code pass.
6. If resolving typing or lint issues requires a major refactor, explain why the refactor is needed, provide pros and cons, and ask for user approval before implementing it.

## Required Approach

- Prefer better type modeling over escape hatches.
- Add or improve shared `type` aliases, generics, discriminated unions, and runtime validation where needed.
- Narrow unknown values with guards and schema validation instead of casting.
- If a third-party API is weakly typed, create typed wrappers at the boundary so the rest of the code stays strict.
- If a lint/type error seems hard to resolve, continue refactoring until the root cause is addressed.

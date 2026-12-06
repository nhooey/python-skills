---
name: python-hygiene-functional-style
description: Write, rewrite, or review Python code, scripts, tests, or bundled skill scripts in pure functional style.
---

# Pure functional Python

Structure Python as a pure functional core over immutable data wrapped in a thin I/O shell, using only libraries within the active tier.

## Core rules

- **Pure core, thin shell:** Keep I/O, clocks, environment reads, and process exits in the shell; core functions take and return plain immutable values.
- **No in-place mutation or reassignment:** Never mutate collections or attributes in place, and bind each local name once; build new values or compose pipelines instead.
- **Immutable data:** Use frozen `dataclass(frozen=True, slots=True)` or `NamedTuple`, `tuple`, `frozenset`, and `MappingProxyType` (or the tier's persistent map) across function boundaries; never write stateful classes.
- **Expressions and composition:** Prefer comprehensions, conditional expressions, and `match` returns over imperative loops; compose small named functions rather than long lambdas.
- **Bounded depth and local laziness:** Avoid unbounded recursion (use `reduce`, `accumulate`, or a local worklist) and pass `tuple` values between core functions rather than single-use generators.
- **Errors as values in the core:** Return expected failures as typed values handled with `match`; reserve exceptions for bugs and shell I/O boundaries.

## Library tiers

Each tier builds on the previous one; import nothing outside the active tier in the core.

- **Tier 1 (standard library):** `functools`, `itertools`, `operator`, frozen `dataclasses` (`replace`), `NamedTuple`, `tuple`, `frozenset`, and `MappingProxyType`.
- **Tier 2 (`toolz` added):** Adds `toolz` (or `cytoolz`, never both) for `pipe`, `compose_left`, `curry`, non-mutating dict helpers (`assoc`, `assoc_in`, `update_in`, `merge`), and sequence helpers (`groupby`, `frequencies`, `partition_all`).
- **Tier 3 (`pyrsistent` added):** Adds `pmap`, `pvector`, `pset`, `freeze`/`thaw` at shell boundaries, `PRecord`/`PClass` for invariant-checked records, and function-local `evolver()` batches.

See [model-tiers/standard.md](model-tiers/standard.md) for expanded idioms, examples, and full API inventories.

## Bundled scripts, tests, and reviews

- **Skill bundled scripts stay on Tier 1:** Ignore higher tier preferences in bundled skill scripts so they run on stock Python 3 with no third-party installs.
- **Test the core directly:** Core tests pass values in and assert values out with no mocks, temp files, or patched clocks; restrict I/O tests to the shell.
- **Code review:** Flag in-place mutation, reassigned names, I/O in the core, mutable default arguments, and imports beyond the active tier.

## Your preferences

Read `python-hygiene-functional-style.preferences.md` beside this skill folder, then `.agents/skills/python-hygiene-functional-style.preferences.md` in the project if they exist.
A project file overrides the user file, and the user file overrides these defaults:

```markdown
- Tier: 1
```

`Tier` is `1` (standard library), `2` (`toolz` added), or `3` (`pyrsistent` added).
Claude Code users can also load preferences via [harness/claude-code.md](harness/claude-code.md).

## Related skills

When a related skill applies and appears in your skill listing, load it without asking; if it is missing, name it and ask whether to install it rather than applying it from memory.

- `coding-agent-workflows`: preferences file resolution and where user choices live.

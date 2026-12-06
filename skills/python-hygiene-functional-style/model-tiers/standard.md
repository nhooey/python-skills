---
tier: standard
min-era: 2024
---

# Pure functional Python: extended guidance

## Core idioms and examples

- **Pure core, thin shell:** Keep file reads, clocks, environment lookups, network calls, printing, writes, and `sys.exit` in `main` and a small shell layer that passes plain values into the core and acts on what comes back.
- **No in-place mutation:** Avoid `append`, `extend`, `update`, `pop`, `sort()`, `+=` on collections, or item and attribute assignment; return a new value using comprehensions, `sorted`, `{**a, **b}`, `dataclasses.replace`, or the active tier's helpers.
- **Single binding:** Avoid reassigning local names inside a function; express step-by-step transformations as a pipeline or `functools.reduce` instead of mutating an accumulator variable in a loop.
- **Immutable data structures:** Use `@dataclass(frozen=True, slots=True)` or `typing.NamedTuple` for records, `tuple` for sequences, `frozenset` for sets, and `types.MappingProxyType` (or the tier's persistent map) for any mapping that leaves the function that built it.
- **Expressions over statements:** Prefer comprehensions, generator expressions, conditional expressions, and `match` statements that return in every branch over imperative loops or `if` chains that mutate variables.
- **Composition:** Combine small named functions with `functools.partial`, `operator.itemgetter`, `operator.attrgetter`, `operator.methodcaller`, and the tier's `pipe` and `curry`; prefer a named function over a long `lambda`.
- **Bounded recursion:** Python lacks tail-call elimination and hits its recursion limit around 1,000 frames; traverse unbounded structures with `functools.reduce`, `itertools.accumulate`, or an explicit worklist kept strictly local to a pure function.
- **Errors as values:** Return domain failures from core functions as explicit values (such as a tuple of error messages or a frozen error dataclass) handled by callers with `match`; reserve exceptions for bugs and shell I/O boundaries, where the shell maps them to exit codes.
- **Local generators:** Because generators are single-use, pass `tuple` values between core functions and confine generator expressions to the expression that consumes them.
- **Data-only classes:** Frozen dataclasses with methods returning new instances are fine; stateful classes whose methods mutate `self` are not.

## Library tier inventories

### Tier 1: standard library

- `functools`: `reduce`, `partial`, `cache`, `singledispatch`.
- `itertools`: `chain`, `groupby` (on sorted input), `accumulate`, `starmap`, `pairwise`, `batched`, `takewhile`, `islice`.
- `operator`: `itemgetter`, `attrgetter`, `methodcaller`, and arithmetic operators for `reduce`.
- Data: `@dataclass(frozen=True, slots=True)` with `dataclasses.replace`, `typing.NamedTuple`, `tuple`, `frozenset`, `types.MappingProxyType`.
- Nested dict updates rebuild each level on the path, such as `{**d, "a": {**d["a"], "b": 1}}`; more than two levels of nesting signals that a record type will read better.

### Tier 2: toolz added

- Composition: `toolz.pipe` for threading a value through steps, `compose_left` for reusable pipelines, and `curry` for partial application.
- Non-mutating dict helpers: `assoc`, `dissoc`, `assoc_in`, `update_in`, `get_in`, `merge`, `merge_with`, `valmap`, `keymap`, `valfilter`, `keyfilter`.
- Sequence helpers: `groupby` (without pre-sorting), `frequencies`, `unique`, `sliding_window`, `partition_all`, `topk`, `concat`, `mapcat`.
- `cytoolz` exposes the same API with higher speed; import whichever the project installs, never both.

### Tier 3: pyrsistent added

- Persistent collections: `pmap`, `pvector`, `pset`, where `set`, `append`, and `remove` return structurally shared copies.
- Boundary conversion: use `freeze` to convert nested dicts, lists, and sets (such as parsed JSON) at the shell boundary, and `thaw` just before serializing output.
- Typed records: use `PRecord` and `PClass` when invariants must be checked on every update rather than only in `__post_init__`.
- Batch updates: use a local evolver (`m.evolver()`, then `.persistent()`) when performing many updates inside a single pure function.

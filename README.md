# ParaconsistentLogic

A small Swift package for experimenting with [four-valued logic](https://en.wikipedia.org/wiki/Four-valued_logic) in a paraconsistent style.

## What this is

Classical Boolean logic has only two truth values: `true` and `false`.

This package uses four values instead:

- `true`
- `false`
- `both` — contradictory information is present
- `unknown` — insufficient information is present

This style is useful when you do **not** want every contradiction to collapse the whole system. In classical logic, once both `true` and `false` are derivable for the same proposition, many systems become unusable because inconsistency spreads too aggressively. A paraconsistent approach allows contradictions to exist locally without making every statement trivially true.

That makes this family of logic attractive for:

- specification systems
- rule engines
- graph-based reasoning
- partial or conflicting knowledge models
- symbolic evaluation of inconsistent inputs

## Important note

This package is intentionally **small and pragmatic**. It is inspired by four-valued / paraconsistent approaches, but it is **not presented here as a complete formal implementation of any specific academic system**.

In other words:

- it is a good reusable kernel for experiments,
- it keeps the API simple,
- and it can later be refined toward a more formal semantics if needed.

## Semantics note

This package intentionally uses **asymmetric conflict handling** for `or` and `and`.

### Disjunction (`or`)

Disjunction is **conflict-preserving**.

Contradictory information is kept visible in the result instead of being silently collapsed away by a definite `true` operand. In particular:

- `Term.disjunction(.true, .both) == .both`
- `Term.disjunction(.both, .unknown) == .both`

### Conjunction (`and`)

Conjunction is **failure-dominant**.

A definite `false` operand is treated as outcome-determining even when the other operand is contradictory. In particular:

- `Term.conjunction(.false, .both) == .false`
- `Term.conjunction(.both, .false) == .false`

This asymmetry is deliberate for downstream systems that want to keep contradictory success states visible in `or`, while still treating definite failure as decisive in `and`.

If you are expecting a more traditional Belnap/Dunn-style intuition with a more uniform treatment of contradiction, this package currently makes a different trade-off in favor of diagnostics, traceability, and auditability.

This package is paraconsistency-inspired, but its current connective semantics are **not** intended as a direct implementation of canonical Belnap/Dunn truth tables.

### Belnap vs Current Semantics

The table below highlights a few representative cases where this package makes a more diagnostic, policy-driven choice:

| Case | Canonical Belnap/Dunn style | Current package |
| --- | --- | --- |
| `true ∨ both` | `true` | `both` |
| `unknown ∨ both` | `true` | `both` |
| `unknown ∧ both` | `false` | `both` |
| `false ∧ both` | `false` | `false` |

In short, canonical Belnap/Dunn connectives are defined by the logical lattice, while this package currently favors contradiction visibility in `or` and definite-failure dominance in `and`.

## Package contents

The package currently provides:

- `Term` — four logical values
- `Expression` — a small AST
- evaluation for conjunction and disjunction
- fluent DSL-style helpers such as `Term.true.or(.both)`
- explicit constructors such as `Expression.or(.true, .both)`
- debug tree rendering for AST inspection

## Example

```swift
import ParaconsistentLogic

let expression = Term.true.or(.both).and(.unknown)

print(expression)
print(expression.evaluate())
print(expression.debugTree())
```

## Design goal

The main goal is to keep the logic layer separate from higher-level domains.

This package should be able to sit underneath other modules such as:

- primitive specification libraries
- graph evaluation frameworks
- DSL or parser layers

without knowing anything about those consumers.

# ParaconsistentLogic

A small Swift package for experimenting with a four-valued, paraconsistent-style logic.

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

This package intentionally treats disjunction (`or`) as **conflict-preserving**.

That means contradictory information is kept visible in the result instead of being silently collapsed away by a definite `true` operand. In particular:

- `Term.disjunction(.true, .both) == .both`
- `Term.disjunction(.both, .unknown) == .both`

This is a deliberate design choice for downstream systems that want to surface conflicts to a later resolution layer instead of erasing them early during expression evaluation.

If you are expecting a more traditional Belnap/Dunn-style intuition where `true` dominates in disjunction, this package currently makes a different trade-off in favor of conflict visibility, auditability, and diagnostics.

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

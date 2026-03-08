public extension Term {
    /// Evaluates a disjunction using the package's conflict-preserving semantics.
    ///
    /// A contradictory operand (`.both`) remains visible in the result instead of
    /// being short-circuited away by `.true`, so `disjunction(.true, .both)` evaluates
    /// to `.both`.
    static func disjunction(_ lhs: Term, _ rhs: Term) -> Term {
        switch (lhs, rhs) {
        case (.both, _), (_, .both):
            return .both
        case (.true, _), (_, .true):
            return .true
        case (.false, .false):
            return .false
        case (.unknown, .unknown):
            return .unknown
        case (.false, .unknown), (.unknown, .false):
            return .unknown
        }
    }

    /// Evaluates a conjunction using the package's failure-dominant semantics.
    ///
    /// In contrast to `disjunction`, which preserves contradiction by letting
    /// `.both` dominate `.true`, conjunction treats a definite `.false` operand
    /// as outcome-determining. As a result, `conjunction(.false, .both)` and
    /// `conjunction(.both, .false)` both evaluate to `.false`.
    static func conjunction(_ lhs: Term, _ rhs: Term) -> Term {
        switch (lhs, rhs) {
        case (.false, _), (_, .false):
            return .false
        case (.both, _), (_, .both):
            return .both
        case (.true, .true):
            return .true
        case (.unknown, .unknown):
            return .unknown
        case (.true, .unknown), (.unknown, .true):
            return .unknown
        }
    }
}

public extension Expression {
    static func or(_ left: Term, _ right: Term) -> Expression {
        .disjunction(left.expression, right.expression)
    }

    static func or(_ left: Expression, _ right: Expression) -> Expression {
        .disjunction(left, right)
    }

    static func and(_ left: Term, _ right: Term) -> Expression {
        .conjunction(left.expression, right.expression)
    }

    static func and(_ left: Expression, _ right: Expression) -> Expression {
        .conjunction(left, right)
    }

    func evaluate() -> Term {
        switch self {
        case .term(let term):
            return term
        case .disjunction(let left, let right):
            return Term.disjunction(left.evaluate(), right.evaluate())
        case .conjunction(let left, let right):
            return Term.conjunction(left.evaluate(), right.evaluate())
        }
    }
}

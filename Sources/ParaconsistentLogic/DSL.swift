public extension Term {
    func or(_ other: Term) -> Expression {
        .disjunction(self.expression, other.expression)
    }

    func and(_ other: Term) -> Expression {
        .conjunction(self.expression, other.expression)
    }

    func or(_ other: Expression) -> Expression {
        .disjunction(self.expression, other)
    }

    func and(_ other: Expression) -> Expression {
        .conjunction(self.expression, other)
    }
}

public extension Expression {
    func or(_ other: Term) -> Expression {
        .disjunction(self, other.expression)
    }

    func and(_ other: Term) -> Expression {
        .conjunction(self, other.expression)
    }

    func or(_ other: Expression) -> Expression {
        .disjunction(self, other)
    }

    func and(_ other: Expression) -> Expression {
        .conjunction(self, other)
    }
}

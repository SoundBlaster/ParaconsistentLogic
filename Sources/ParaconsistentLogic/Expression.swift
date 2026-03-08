public indirect enum Expression: Codable, Hashable, Sendable {
    case term(Term)
    case disjunction(Expression, Expression)
    case conjunction(Expression, Expression)
}

public extension Term {
    var expression: Expression {
        .term(self)
    }
}

extension Expression: CustomStringConvertible {
    public var description: String {
        switch self {
        case .term(let term):
            return term.rawValue
        case .disjunction(let left, let right):
            return "or(\(left), \(right))"
        case .conjunction(let left, let right):
            return "and(\(left), \(right))"
        }
    }
}

public extension Expression {
    func debugTree(indentation: String = "") -> String {
        switch self {
        case .term(let term):
            return "\(indentation)\(term.rawValue)"
        case .disjunction(let left, let right):
            return """
            \(indentation)disjunction
            \(left.debugTree(indentation: indentation + "  "))
            \(right.debugTree(indentation: indentation + "  "))
            """
        case .conjunction(let left, let right):
            return """
            \(indentation)conjunction
            \(left.debugTree(indentation: indentation + "  "))
            \(right.debugTree(indentation: indentation + "  "))
            """
        }
    }
}

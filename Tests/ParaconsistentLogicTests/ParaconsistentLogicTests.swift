import Testing
@testable import ParaconsistentLogic

struct ParaconsistentLogicTests {
    @Test("Disjunction evaluates expected sample cases")
    func disjunctionSamples() {
        #expect(Term.disjunction(.true, .false) == .true)
        #expect(Term.disjunction(.true, .both) == .both)
        #expect(Term.disjunction(.both, .unknown) == .both)
        #expect(Term.disjunction(.false, .false) == .false)
        #expect(Term.disjunction(.unknown, .unknown) == .unknown)
    }

    @Test("Conjunction evaluates expected sample cases")
    func conjunctionSamples() {
        #expect(Term.conjunction(.true, .true) == .true)
        #expect(Term.conjunction(.false, .unknown) == .false)
        #expect(Term.conjunction(.false, .both) == .false)
        #expect(Term.conjunction(.both, .false) == .false)
        #expect(Term.conjunction(.both, .true) == .both)
        #expect(Term.conjunction(.unknown, .unknown) == .unknown)
    }

    @Test("Fluent DSL builds evaluatable expressions")
    func fluentDSL() {
        let expression = Term.true.or(.both).and(.unknown)

        #expect(expression.description == "and(or(true, both), unknown)")
        #expect(expression.evaluate() == .both)
    }

    @Test("Static constructors match fluent style")
    func staticConstructors() {
        let fluent = Term.true.or(.both)
        let explicit = Expression.or(.true, .both)

        #expect(fluent == explicit)
    }
}

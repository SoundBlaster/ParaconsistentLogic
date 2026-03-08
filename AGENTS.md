# Repository Guidelines

## Project Structure & Module Organization
ParaconsistentLogic is a small Swift package focused on a four-valued logic kernel. Library sources live under `Sources/ParaconsistentLogic/`. Keep core truth values in `Term.swift`, the AST in `Expression.swift`, evaluation rules in `Evaluation.swift`, fluent builders in `DSL.swift`, and inspection helpers in `Debug.swift`. Tests live under `Tests/ParaconsistentLogicTests/` and should mirror the public API areas they cover. Keep the package domain-agnostic: higher-level specification, graph, or rule-engine concerns should stay outside this target.

## Build, Test, and Development Commands
Run `swift build` from the repository root to compile the package and surface warnings. Use `swift test` for the full test suite. Scope a single test with `swift test --filter ParaconsistentLogicTests/testName` when iterating. Run `swift package resolve` if dependency or toolchain state drifts. Use `swift build -c release` before benchmarking or validating release-oriented behavior.

## Coding Style & Naming Conventions
Follow Swift API Design Guidelines with four-space indentation and no tabs. Use `UpperCamelCase` for types and `lowerCamelCase` for members. Prefer small, explicit extensions grouped by responsibility, matching the current file split. Keep public APIs minimal and composable, and preserve `Sendable`, `Codable`, and `Hashable` conformances where they are part of the library contract. Add concise `///` documentation comments when introducing new public API surface.

## Testing Guidelines
This package uses Swift Testing (`import Testing`) rather than XCTest. Name test suites after the area under test and give each `@Test` a descriptive title. Cover both nominal and edge cases for each truth-table change, especially interactions involving `.both` and `.unknown`. When adjusting evaluation semantics, add or update tests before changing implementation so the behavior remains explicit and reviewable.

## Commit & Pull Request Guidelines
Write commit subjects in the imperative mood and keep them concise, ideally under 72 characters. Separate mechanical refactors from semantic logic changes when possible. Before opening a pull request, make sure `swift build` and `swift test` pass. PR descriptions should summarize the semantic change, list any truth-table updates, and include small usage examples when the public DSL or evaluation behavior changes.

## Additional Notes
Do not commit generated SwiftPM artifacts such as `.build/` or user-specific metadata like `.DS_Store`. Preserve the package's current pragmatic scope: this library is an experimental logic kernel, not a full formal proof system. If you extend the operator set or AST shape, keep the README examples in sync so downstream users can discover the new behavior quickly.

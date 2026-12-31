# Python Coding Guidelines

> **IMPORTANT: Always choose the simplest solution that satisfies the requirements with the least code, fewest files, and lowest complexity.**

## 1. Keep Code Minimal — Highest Priority

- Write only the code necessary.
- Do not over-engineer.
- Do not implement unrequested features.
- Avoid speculative abstractions and configuration.
- Prefer readable code over clever code.
- Remove unused code, imports, and dependencies within the approved scope.

## 2. Use Existing Solutions First

Follow this priority:

**Python standard library → Existing project code → Established third-party libraries → Custom code.**

Do not reinvent existing functionality or introduce dependencies for trivial operations.

## 3. Strong Typing

- Use Python type annotations.
- Type function parameters and return values.
- Keep Pyright strict mode enabled.
- Avoid unnecessary use of `Any`.
- Allow type inference for obvious local variables.
- Never suppress type errors merely to pass checks.

## 4. Code Style and Naming

- Follow the project's Ruff configuration.
- Use descriptive and consistent names.
- Follow established Python naming conventions.
- Prefer clear, idiomatic Python.
- Avoid unnecessary comments and redundant code.

## 5. Keep Files Small and Focused

- Give each module a clear responsibility.
- Split genuinely large or complex modules.
- Do not create separate files for trivial functionality.
- Preserve the existing project structure.

Prefer few focused files over many tiny files.

## 6. Reuse Without Over-Abstracting

- Follow KISS, DRY, and YAGNI.
- Prefer composition over unnecessary inheritance.
- Extract meaningful reusable functionality.
- Avoid abstractions for one-off operations.
- Apply SOLID principles when they reduce complexity.

## 7. Dependency Management

- Use uv for package and environment management.
- Declare dependencies in `pyproject.toml`.
- Maintain the dependency lockfile.
- Separate runtime, development, and documentation dependencies.
- Do not introduce dependencies without justification.

## 8. Architecture

- Keep architecture simple and modular.
- Separate business logic from external integrations.
- Minimize coupling between modules.
- Avoid unnecessary classes, design patterns, and layers.
- Introduce infrastructure only when requirements justify it.

## 9. Error Handling and Logging

- Handle errors explicitly.
- Catch specific exceptions.
- Do not silently suppress failures.
- Provide meaningful error messages.
- Use standard logging where appropriate.
- Never log secrets or sensitive information.

## 10. Testing

- Use pytest.
- Test expected behavior and important edge cases.
- Keep unit tests fast and isolated.
- Use integration tests for external systems.
- Avoid unnecessary mocking.
- Add regression tests for bug fixes.
- Keep tests deterministic where possible.

## 11. Performance

- Choose appropriate algorithms and data structures.
- Avoid unnecessary computation and memory usage.
- Do not prematurely optimize.
- Measure performance before introducing complexity.
- Preserve correctness when optimizing.

## 12. Documentation

- Document public APIs and non-obvious behavior.
- Keep documentation concise and accurate.
- Explain intent rather than restating implementation.
- Update relevant documentation when behavior changes.
- Follow the existing MkDocs documentation structure.

## 13. Security

- Validate untrusted inputs.
- Never hardcode credentials or secrets.
- Avoid unsafe execution and deserialization.
- Use secure defaults.
- Follow least-privilege principles.

## 14. Verification

Use the existing development commands:

- `make check`
- `make build`
- `make docs-build` (when applicable)

Never disable formatting, linting, type checking, or tests merely to make verification pass.

Report any checks that could not be performed.

---

## Non-Negotiables

- **MINIMAL CODE**
- **STRONG TYPES**
- **FEW, FOCUSED FILES**
- **EXISTING SOLUTIONS FIRST**
- **NO OVER-ENGINEERING**
- **RELIABLE TESTS**
- **VERIFIED CHANGES**

## Engineering Philosophy

Minimal code. Strong types. Few files. Simple architecture. Custom code only when necessary. No unnecessary complexity.

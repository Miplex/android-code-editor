# Contributing to CodeLite Mobile

Thank you for contributing to CodeLite Mobile! Please follow these guidelines to maintain code quality, architectural consistency, and reliability.

## Code Style & Readability
- Follow standard Dart and Flutter lint rules.
- Use descriptive names; avoid cryptic abbreviations and excessive nesting.
- Explicitly type public methods, classes, and complex variables.
- Keep source files focused and cohesive. Split large modules logically.
- Document public APIs using DartDoc comments.

## Architecture Guidelines
- Respect the layered architecture: Presentation -> Application -> Domain -> Data -> Platform.
- Do not introduce circular dependencies.
- Use Riverpod for state management and go_router for navigation.

## Testing & Quality Assurance
- Write unit tests for domain models, text models, and parsers.
- Write widget/integration tests for UI components and workspace interactions.
- Never submit code that breaks existing tests or compilation.

## Pull Request Process
1. Ensure all tests pass.
2. Update [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [AI_CHANGELOG.md](AI_CHANGELOG.md) if applicable.
3. Submit a clear summary of changes, architectural considerations, and test results.

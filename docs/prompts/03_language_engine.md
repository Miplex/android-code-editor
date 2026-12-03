# Prompt 03: Phase 4 — Tree-sitter & Syntax Highlighting

## Objective
Integrate Tree-sitter parsers via Dart FFI to provide incremental syntax parsing and highlighting for supported programming languages.

## Existing Repository Inspection Requirements
- Review FFI integration guidelines and parser binary packaging requirements in [MASTER_DEVELOPMENT_SPEC.md](MASTER_DEVELOPMENT_SPEC.md).

## Implementation Scope
- Dart FFI bindings for Tree-sitter core runtime.
- Language grammar loading mechanism (`.so` binaries for ARM64 Android).
- Incremental tree update on text editing operations.
- Syntax highlight span generator mapped to editor view.

## Architecture Constraints
- Run parsing operations in background isolates to prevent UI blocking.

## Code Readability Requirements
- Clear FFI pointer management and well-documented parsing adapters.

## Testing Requirements
- Unit tests verifying correct AST generation and token span mapping for test code snippets.

## Acceptance Criteria
- Syntax highlighting updates incrementally within 50ms of text modification.

## Required Documentation Updates
- Update [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [AI_CHANGELOG.md](AI_CHANGELOG.md).

## Final Reporting Requirements
- Summary of parser integration, FFI bindings, and test validation.

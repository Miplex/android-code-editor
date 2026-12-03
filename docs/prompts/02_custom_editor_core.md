# Prompt 02: Phase 2 — Custom Editor Core & Text Model

## Objective
Build the high-performance text editor core, integrating the Piece Table text model, custom `RenderBox` text layout, line numbering gutter, selection handling, soft wrapping, undo/redo history, Unicode/UTF-16 offset handling, and Android IME integration.

## Existing Repository Inspection Requirements
- Review [MASTER_DEVELOPMENT_SPEC.md](MASTER_DEVELOPMENT_SPEC.md) (performance criteria & benchmarks) and [ARCHITECTURE.md](ARCHITECTURE.md).

## Implementation Scope
- Implement Piece Table data structure in Dart with original buffer and add buffer.
- Build custom `RenderBox` editor view for virtualized line rendering.
- Implement selection, clipboard operations, and undo/redo transaction stack.
- Handle Android IME input, composition regions, and hardware key events.

## Architecture Constraints
- Keep text model independent of Flutter UI rendering.

## Code Readability Requirements
- Clear algorithmic comments for Piece Table and rendering layout calculations.

## Testing Requirements
- Comprehensive unit tests for Piece Table insertions, deletions, undo/redo operations, and UTF-16/UTF-8 offset conversions.

## Acceptance Criteria
- Typing latency < 16ms per frame on test device with 1,000-line files.

## Required Documentation Updates
- Update [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [AI_CHANGELOG.md](AI_CHANGELOG.md).

## Final Reporting Requirements
- Summary of text model implementation, performance benchmark results, and tests executed.

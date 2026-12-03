# Prompt 06: Phase 5 & 7 — LSP Language Intelligence & Version Control

## Objective
Implement LSP client communication (JSON-RPC over stdio/sockets) for language intelligence (autocompletion, diagnostics, go-to-definition) and integrate Git version control operations and SSH keys.

## Existing Repository Inspection Requirements
- Review LSP protocol specs and Git command wrapper architecture in [ARCHITECTURE.md](ARCHITECTURE.md).

## Implementation Scope
- LSP Client manager, JSON-RPC parser, diagnostics view, and completion overlay.
- Git repository status checker, diff viewer, commit interface, and SSH key manager.

## Architecture Constraints
- Run LSP server processes and Git operations in background isolates.

## Code Readability Requirements
- Well-documented JSON-RPC message handlers and Git command wrappers.

## Testing Requirements
- Unit tests for JSON-RPC message serialization and Git command parsing.

## Acceptance Criteria
- LSP autocompletion suggestions appear within 100ms; Git status accurately reflects working directory changes.

## Required Documentation Updates
- Update [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [AI_CHANGELOG.md](AI_CHANGELOG.md).

## Final Reporting Requirements
- Summary of LSP integration, Git tools, and test validation.

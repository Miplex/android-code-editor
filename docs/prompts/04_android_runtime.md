# Prompt 04: Phase 3 — Android Storage Access Framework & File Management

## Objective
Implement secure file access using Android Storage Access Framework (SAF), enabling opening directories, reading/writing files, caching document tree permissions, and workspace file search.

## Existing Repository Inspection Requirements
- Review Android platform integration specifications for SAF and persistent URI permissions in [ARCHITECTURE.md](ARCHITECTURE.md).

## Implementation Scope
- MethodChannel / Native integration for SAF document tree picker and persistent permissions.
- File system abstraction layer supporting local and SAF-backed files.
- Drift SQLite repository for recently opened files and workspace states.
- File search indexer.

## Architecture Constraints
- Decouple file I/O operations from UI widgets using repository pattern.

## Code Readability Requirements
- Explicit error handling for permission revocation and I/O failures.

## Testing Requirements
- Unit and integration tests for file repository CRUD operations and URI permission caching.

## Acceptance Criteria
- External directory access persists across application restarts.

## Required Documentation Updates
- Update [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [AI_CHANGELOG.md](AI_CHANGELOG.md).

## Final Reporting Requirements
- Summary of SAF integration, storage repository implementation, and test status.

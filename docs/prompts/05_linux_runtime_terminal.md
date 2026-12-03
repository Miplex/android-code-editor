# Prompt 05: Phase 6 — Android Runtime, Linux Runtime & Terminal

## Objective
Implement an embedded terminal emulator and optional PRoot-based Linux runtime environment enabling execution of CLI tools and compilers on Android without root access.

## Existing Repository Inspection Requirements
- Review PRoot integration guidelines and PTY terminal emulation requirements in [MASTER_DEVELOPMENT_SPEC.md](MASTER_DEVELOPMENT_SPEC.md).

## Implementation Scope
- PRoot environment bootstrap and filesystem manager.
- PTY terminal emulator view in Flutter.
- Process execution manager for running shell commands and capturing stdout/stderr.

## Architecture Constraints
- Ensure graceful degradation when Linux runtime is not installed or supported.

## Code Readability Requirements
- Clear process lifecycle management and terminal buffer handling.

## Testing Requirements
- Unit tests for terminal session state and command dispatcher.

## Acceptance Criteria
- Terminal successfully executes basic shell commands in PRoot environment.

## Required Documentation Updates
- Update [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [AI_CHANGELOG.md](AI_CHANGELOG.md).

## Final Reporting Requirements
- Summary of terminal emulator, PRoot setup, and verification results.

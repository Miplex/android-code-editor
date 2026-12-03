# Prompt 00: Phase 1 — Flutter Foundation, UI & Workspace

## Objective
Initialize the Flutter project structure, configure `pubspec.yaml` with core dependencies (Riverpod, go_router, drift, etc.), establish layer folder architecture, and set up base Material 3 theme and routing.

## Existing Repository Inspection Requirements
- Inspect [MASTER_DEVELOPMENT_SPEC.md](MASTER_DEVELOPMENT_SPEC.md) and [ARCHITECTURE.md](ARCHITECTURE.md).
- Review existing repository files.

## Implementation Scope
- Create Flutter project directory structure (`lib/presentation`, `lib/application`, `lib/domain`, `lib/data`, `lib/platform`).
- Configure `pubspec.yaml` with agreed dependencies.
- Setup base Material 3 theme and `go_router` navigation scaffolding.

## Architecture Constraints
- Adhere strictly to the layered architecture.
- Use Riverpod for global state management.

## Code Readability Requirements
- Explicit typing, descriptive naming, clean file separation.

## Testing Requirements
- Unit test for foundational router configuration and initial theme providers.

## Acceptance Criteria
- App compiles and runs successfully on Android emulator/device showing base scaffold.

## Required Documentation Updates
- Update [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) (mark Phase 1 as in progress/completed) and [AI_CHANGELOG.md](AI_CHANGELOG.md).

## Final Reporting Requirements
- Provide summary of setup, files created, build status, and test results.

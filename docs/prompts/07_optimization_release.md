# Prompt 07: Phase 7 — Optimization & Release Packaging

## Objective
Perform comprehensive performance profiling, memory optimization, battery usage audit, and release packaging (APK / App Bundle) for CodeLite Mobile.

## Existing Repository Inspection Requirements
- Review all previous module implementations and performance benchmark criteria in [MASTER_DEVELOPMENT_SPEC.md](MASTER_DEVELOPMENT_SPEC.md).

## Implementation Scope
- Performance profiling of editor rendering and memory footprint under heavy load against defined benchmarks.
- ProGuard / R8 rules for native Android components and FFI libraries.
- Release signing and build configuration.

## Architecture Constraints
- Ensure zero memory leaks in editor view and background isolates.

## Code Readability Requirements
- Final code cleanup and documentation review.

## Testing Requirements
- Full integration test suite run across multiple Android device profiles.

## Acceptance Criteria
- Successful build of signed release APK/AAB meeting all performance and stability criteria.

## Required Documentation Updates
- Finalize [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [AI_CHANGELOG.md](AI_CHANGELOG.md).

## Final Reporting Requirements
- Comprehensive final project report, release build status, and known limitations.

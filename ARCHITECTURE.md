# Architecture Specification - CodeLite Mobile

## 1. Layered Architecture
CodeLite Mobile follows a clean layered architecture, ensuring separation of concerns and testability.

```mermaid
graph TD
    UI[Presentation Layer: Flutter Widgets / Riverpod / go_router] --> App[Application Layer: Use Cases / Controllers]
    App --> Domain[Domain Layer: Entities / Text Models / LSP Models]
    App --> Data[Data Layer: Drift DB / SAF Repository / Git Client]
    Data --> Platform[Platform Integration: FFI / JNI / PRoot / LSP Process]
```

## 2. Module Responsibilities
- **Presentation Layer**: Flutter widgets, theme management, workspace panels (Activity Bar, Project Explorer, Editor Workspace, Bottom Panel, Status Bar), dialogs.
- **Application Layer**: Riverpod providers (`WorkspaceNotifier`, `ExplorerNotifier`, `EditorTabsNotifier`, `BottomPanelNotifier`), state orchestration.
- **Domain Layer**: Core data structures (`FileNode`, `EditorTab`, `BottomPanelState`).
- **Data Layer**: Local storage via Drift (SQLite), file system access repository abstractions.
- **Platform Integration Layer**: Native Dart FFI bindings to Tree-sitter, process management for LSP servers and PRoot Linux runtime.

## 3. Editor Core Architecture & Document Model (Phase 2.1 Implemented)
- **Document Model (`TextDocument`)**: Independent text document model utilizing a **Piece Table** architecture.
- **Piece Table Buffers**:
  - Original Buffer (immutable initial file string).
  - Add Buffer (append-only string buffer for insertions).
- **Line Indexing (`DocumentLineIndex`)**: Tracks line start offsets and provides O(log N) line lookups via binary search and O(1) offset-to-position conversions supporting LF and CRLF line endings.
- **Unicode & UTF-16 Offsets**: Canonical offset system based on UTF-16 code units compatible with Dart strings and Flutter TextInput APIs.
- **Revision Tracking**: Monotonically increasing revision counter updated on every successful document mutation.

## 4. Explorer & Filesystem Status
- **Phase 1 Status**: Project Explorer uses an in-memory sample tree model with repository state management.
- **Phase 3 Integration**: Will integrate Android Storage Access Framework (SAF) document tree traversal and persistent URI permissions.

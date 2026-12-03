# Development Roadmap - CodeLite Mobile

## Phase 0: Project Specification & Documentation (Completed)
- **Objective**: Establish project documentation, architecture, roadmap, and task prompts.
- **Milestone**: Complete specification repository.
- **Acceptance Criteria**: All core docs and prompt pack created and validated.

## Phase 1: Flutter Foundation, UI & Workspace
- **Objective**: Setup Flutter project structure, Riverpod state management, go_router navigation, adaptive split-pane UI, and theme system.
- **Milestone**: Functional IDE shell with file explorer sidebar, tabbed editor header, and bottom panel.
- **Acceptance Criteria**: App runs on Android phone and tablet with responsive layout switching.

## Phase 2: Custom Editor Core & Text Model
- **Objective**: Implement Piece Table text model, custom RenderBox text view, line numbering, scrolling, selection, clipboard, undo/redo history, and IME integration.
- **Milestone**: Smooth, high-performance text editing supporting syntax themes and soft wrapping.
- **Acceptance Criteria**: Typing latency < 16ms per frame on test device with 1,000-line files.

## Phase 3: Android Storage Access Framework & File Management
- **Objective**: Implement SAF directory tree traversal, file CRUD operations, search, and persistent URI permission grants.
- **Milestone**: Seamless folder opening and file editing from external storage.
- **Acceptance Criteria**: Persistent file access across application restarts.

## Phase 4: Tree-sitter & Syntax Highlighting
- **Objective**: Integrate Tree-sitter FFI bindings, language parsers, and incremental highlight rendering.
- **Milestone**: Multi-language syntax highlighting for Dart, Python, JS/TS, Rust, C++.
- **Acceptance Criteria**: Correct syntax tokenization updated incrementally within 50ms on edit.

## Phase 5: LSP & Language Intelligence
- **Objective**: Implement JSON-RPC transport, LSP client manager, diagnostics gutter, completion popups, and go-to-definition.
- **Milestone**: Autocompletion and diagnostics working for supported languages.
- **Acceptance Criteria**: Completion suggestions rendered within 100ms of trigger.

## Phase 6: Android Runtime, Linux Runtime & Terminal
- **Objective**: Integrate PRoot-distro setup, PTY terminal emulator, process management, and shell execution.
- **Milestone**: Functional embedded terminal running Linux CLI tools on Android.
- **Acceptance Criteria**: Ability to run basic shell commands and compilers inside the IDE terminal.

## Phase 7: Git, SSH, Optimization & Release
- **Objective**: Integrate Git operations, diff viewer, SSH key manager, performance profiling, memory optimization, and release packaging.
- **Milestone**: Production-ready APK / App Bundle built and verified.
- **Acceptance Criteria**: All automated and manual test suites pass successfully.

# Master Development Specification - CodeLite Mobile

## 1. Product Vision & Scope
CodeLite Mobile is a universal mobile IDE for Android designed for Web, Backend, Systems, and Mobile developers. It provides a native development experience on mobile devices, allowing developers to write, inspect, parse, test, and execute code directly on Android.

## 2. Functional Modules
1. **Workspace & Explorer**: Folder tree management, file search, recent projects, Storage Access Framework (SAF) integration.
2. **Editor Core**: Custom high-performance text editor view, Piece Table text model, syntax highlighting via Tree-sitter, virtualized rendering, soft wrapping, line numbers, gutter, multi-cursor and selection support.
3. **Language Intelligence (LSP)**: LSP client manager, diagnostics view, completion popups, hover information, symbol search, formatting.
4. **Terminal & Runtime (Optional)**: Embedded terminal emulator, PRoot Linux environment (proot-distro), command execution, shell session management.
5. **Version Control**: Git status, diff viewer, commit interface, branch management, SSH key management.
6. **Settings & Extensions**: Theme engine, keybinding manager, font configuration.

## 3. Runtime Capability Matrix
To prevent ambiguity, CodeLite Mobile strictly distinguishes between syntax highlighting, LSP language intelligence, runtime execution, compilation, and application building:

| Language | Syntax Highlighting (Tree-sitter) | LSP Intelligence | Runtime Execution (via Linux Runtime / PRoot) | Compilation (via Linux Runtime) |
| :--- | :---: | :---: | :---: | :---: |
| Dart / Flutter | Yes | Yes (Dart Analysis Server) | Yes (Dart VM / Flutter SDK) | Yes (`flutter build` / `dart compile`) |
| Python | Yes | Yes (Pyright / Jedi) | Yes (Python Interpreter) | Interpreted |
| JavaScript / TypeScript | Yes | Yes (TS Server) | Yes (Node.js) | Yes (Tsc / Bundlers) |
| Rust | Yes | Yes (rust-analyzer) | Yes (Cargo binary) | Yes (`cargo build`) |
| C / C++ | Yes | Yes (clangd) | Yes (Compiled Binaries) | Yes (`gcc` / `clang`) |
| Go | Yes | Yes (gopls) | Yes (Go binaries) | Yes (`go build`) |
| HTML / CSS / JSON | Yes | Yes (Web LSP servers) | N/A | N/A |

*Note: Syntax highlighting and LSP intelligence operate on device without requiring the Linux runtime. Actual code execution and compilation require the optional PRoot-based Linux runtime.*

## 4. Performance Criteria & Benchmark Specification
Performance targets are defined with strict measurement conditions to ensure responsiveness:

| Metric | Test Device Profile | Document Size | Test Operation | Measurement Methodology | Target | Acceptable Failure Condition |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Typing Latency** | Mid-range ARM64 (e.g. Snapdragon 700 series) | 1,000 lines | Continuous fast typing (60 keys/sec) | Flutter Timeline profiling (`flutter run --profile`) | < 16ms per frame | No dropped frames during normal burst typing |
| **File Opening** | Mid-range ARM64 | 10 MB (approx. 200,000 lines) | Cold load and render first viewport | Stopwatch from open action to first paint | < 500ms | < 1,000ms on constrained I/O |
| **Syntax Highlighting** | Mid-range ARM64 | 5,000 lines | Incremental parse on single line edit | Stopwatch measuring Tree-sitter incremental re-parse | < 50ms | < 100ms |

## 5. Technical Constraints & Architectural Risks
1. **Flutter Text Input & IME**: Handling complex keyboard input, composition regions, and hardware keyboard shortcuts without native stutter.
2. **Unicode & UTF-16 / UTF-8 Offsets**: Bridging Dart String UTF-16 code units with Tree-sitter byte offsets and LSP UTF-16 character offsets.
3. **Large-File Rendering**: Virtualized rendering of large files (>10MB) using efficient chunking in Piece Table.
4. **Tree-sitter Grammars**: Compiling and loading native shared libraries (.so) for Tree-sitter parsers across ARM64 Android architectures.
5. **LSP Lifecycle**: Managing background LSP server processes, memory limits, and auto-restart policies.
6. **SAF Permissions**: Maintaining persistent document tree permissions across Android app restarts via `TakePersistableUriPermission`.
7. **PRoot Filesystem**: Setting up unprivileged PRoot environments for Linux binaries on Android.
8. **Background Restrictions**: Managing long-running terminal and server processes under Android battery optimization and background execution limits.

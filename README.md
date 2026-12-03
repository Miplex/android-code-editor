# CodeLite Mobile

CodeLite Mobile is a lightweight, high-performance Android Code Editor and Mobile IDE combining the responsiveness of Sublime Text, the workspace organization of VS Code, and native Android platform integration.

## Key Features & Current Status (Phase 1 Completed)
- **Flutter Foundation & UI Workspace**: Fully implemented responsive IDE workbench supporting both compact smartphone layouts (with toggleable explorer drawer) and expanded tablet split-pane layouts.
- **Activity Bar & Project Explorer**: Interactive tree view supporting file/folder inspection, creation, and deletion (currently operating via in-memory repository state, preparing architecture for Android SAF integration in Phase 3).
- **Editor Workspace & Tabs**: Multi-tab management, active tab state switching, closing, unsaved indicators, breadcrumb navigation, and line-numbered preview shell ready for Phase 2 Custom Editor Core.
- **Bottom Panel & Status Bar**: Collapsible bottom container with tab headers (Terminal, Problems, Output, Debug Console) and contextual status bar.
- **Theme Engine**: Material 3 Dark and Light themes controlled via Riverpod.

## Target Platforms
- Android Smartphones (API 26+)
- Android Tablets (Foldable and multi-pane adaptive layouts)

## Architecture Overview
- **UI & State**: Flutter, Riverpod, go_router.
- **Editor Shell**: Tabbed workspace, breadcrumbs, line numbering gutter, and preview pane.
- **Storage & State**: Drift (SQLite) and path providers configured for future workspace persistence.

## Getting Started
See [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md) and [docs/prompts/](docs/prompts/) for development guides and task prompts.

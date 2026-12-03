import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/editor_tab.dart';

@immutable
class EditorTabsState {
  final List<EditorTab> tabs;
  final String? activeTabId;

  const EditorTabsState({
    this.tabs = const [],
    this.activeTabId,
  });

  EditorTabsState copyWith({
    List<EditorTab>? tabs,
    String? activeTabId,
  }) {
    return EditorTabsState(
      tabs: tabs ?? this.tabs,
      activeTabId: activeTabId ?? this.activeTabId,
    );
  }

  EditorTab? get activeTab {
    if (activeTabId == null) return null;
    try {
      return tabs.firstWhere((t) => t.id == activeTabId);
    } catch (_) {
      return tabs.isNotEmpty ? tabs.first : null;
    }
  }
}

class EditorTabsNotifier extends StateNotifier<EditorTabsState> {
  EditorTabsNotifier()
      : super(const EditorTabsState(
          tabs: [
            EditorTab(
              id: '/workspace/lib/main.dart',
              path: '/workspace/lib/main.dart',
              title: 'main.dart',
              language: 'dart',
              contentPreview:
                  '// CodeLite Mobile - Temporary Editor Preview\nvoid main() {\n  runApp(const CodeLiteApp());\n}',
            ),
          ],
          activeTabId: '/workspace/lib/main.dart',
        ));

  void openTab(String path, String title, String language,
      {String content = ''}) {
    final existingIndex = state.tabs.indexWhere((t) => t.path == path);
    if (existingIndex >= 0) {
      state = state.copyWith(activeTabId: state.tabs[existingIndex].id);
    } else {
      final newTab = EditorTab(
        id: path,
        path: path,
        title: title,
        language: language,
        contentPreview:
            content.isNotEmpty ? content : '// Content preview for $title',
      );
      state = state.copyWith(
        tabs: [...state.tabs, newTab],
        activeTabId: newTab.id,
      );
    }
  }

  void closeTab(String id) {
    final updatedTabs = state.tabs.where((t) => t.id != id).toList();
    String? newActiveId = state.activeTabId;

    if (state.activeTabId == id) {
      if (updatedTabs.isNotEmpty) {
        newActiveId = updatedTabs.last.id;
      } else {
        newActiveId = null;
      }
    }

    state = state.copyWith(tabs: updatedTabs, activeTabId: newActiveId);
  }

  void setActiveTab(String id) {
    state = state.copyWith(activeTabId: id);
  }

  void setDirty(String id, bool isDirty) {
    state = state.copyWith(
      tabs: state.tabs
          .map((t) => t.id == id ? t.copyWith(isDirty: isDirty) : t)
          .toList(),
    );
  }
}

final editorTabsProvider =
    StateNotifierProvider<EditorTabsNotifier, EditorTabsState>((ref) {
  return EditorTabsNotifier();
});

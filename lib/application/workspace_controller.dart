import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@immutable
class WorkspaceState {
  final String projectName;
  final String projectPath;
  final bool isExplorerVisible;
  final String activeView; // 'explorer', 'search', 'git', 'settings'

  const WorkspaceState({
    this.projectName = 'My Workspace',
    this.projectPath = '/workspace',
    this.isExplorerVisible = true,
    this.activeView = 'explorer',
  });

  WorkspaceState copyWith({
    String? projectName,
    String? projectPath,
    bool? isExplorerVisible,
    String? activeView,
  }) {
    return WorkspaceState(
      projectName: projectName ?? this.projectName,
      projectPath: projectPath ?? this.projectPath,
      isExplorerVisible: isExplorerVisible ?? this.isExplorerVisible,
      activeView: activeView ?? this.activeView,
    );
  }
}

class WorkspaceNotifier extends StateNotifier<WorkspaceState> {
  WorkspaceNotifier() : super(const WorkspaceState());

  void setProject(String name, String path) {
    state = state.copyWith(projectName: name, projectPath: path);
  }

  void toggleExplorer() {
    state = state.copyWith(isExplorerVisible: !state.isExplorerVisible);
  }

  void setActiveView(String view) {
    state = state.copyWith(activeView: view, isExplorerVisible: true);
  }
}

final workspaceProvider =
    StateNotifierProvider<WorkspaceNotifier, WorkspaceState>((ref) {
  return WorkspaceNotifier();
});

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/workspace_controller.dart';
import '../widgets/activity_bar.dart';
import '../widgets/project_explorer.dart';
import '../widgets/editor_workspace.dart';
import '../widgets/bottom_panel.dart';
import '../widgets/status_bar.dart';

class WorkspaceScreen extends ConsumerWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspaceState = ref.watch(workspaceProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = constraints.maxWidth >= 700;

        return Scaffold(
          body: Column(
            children: [
              // Main IDE Body
              Expanded(
                child: Row(
                  children: [
                    const ActivityBar(),
                    if (isExpanded && workspaceState.isExplorerVisible)
                      const ProjectExplorer(),
                    if (isExpanded && workspaceState.isExplorerVisible)
                      const VerticalDivider(width: 1, thickness: 1),
                    const Expanded(
                      child: Column(
                        children: [
                          Expanded(child: EditorWorkspace()),
                          BottomPanel(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Status Bar
              const StatusBar(),
            ],
          ),
          drawer: !isExpanded && workspaceState.isExplorerVisible
              ? const Drawer(
                  child: SafeArea(
                    child: ProjectExplorer(),
                  ),
                )
              : null,
          appBar: !isExpanded
              ? AppBar(
                  title: Text(workspaceState.projectName),
                  leading: Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                )
              : null,
        );
      },
    );
  }
}

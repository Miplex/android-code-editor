import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/workspace_controller.dart';
import '../../app/theme/theme_provider.dart';

class ActivityBar extends ConsumerWidget {
  const ActivityBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const activeView = 'explorer'; // ref.watch(workspaceProvider).activeView;
    const isExplorerVisible =
        true; // ref.watch(workspaceProvider).isExplorerVisible;
    final themeMode = ref.watch(themeModeProvider);

    return Container(
      width: 56,
      color: Theme.of(context).cardColor,
      child: Column(
        children: [
          const SizedBox(height: 8),
          _ActivityButton(
            icon: Icons.folder_outlined,
            activeIcon: Icons.folder,
            isActive: activeView == 'explorer' && isExplorerVisible,
            onPressed: () {
              ref.read(workspaceProvider.notifier).setActiveView('explorer');
              ref.read(workspaceProvider.notifier).toggleExplorer();
            },
            tooltip: 'Explorer',
          ),
          _ActivityButton(
            icon: Icons.search,
            activeIcon: Icons.search,
            isActive: activeView == 'search',
            onPressed: () {
              ref.read(workspaceProvider.notifier).setActiveView('search');
            },
            tooltip: 'Search',
          ),
          _ActivityButton(
            icon: Icons.source_outlined,
            activeIcon: Icons.source,
            isActive: activeView == 'git',
            onPressed: () {
              ref.read(workspaceProvider.notifier).setActiveView('git');
            },
            tooltip: 'Source Control',
          ),
          const Spacer(),
          IconButton(
            icon: Icon(
              themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
              size: 22,
            ),
            onPressed: () {
              ref.read(themeModeProvider.notifier).toggleTheme();
            },
            tooltip: 'Toggle Theme',
          ),
          _ActivityButton(
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings,
            isActive: activeView == 'settings',
            onPressed: () {
              ref.read(workspaceProvider.notifier).setActiveView('settings');
            },
            tooltip: 'Settings',
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _ActivityButton extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onPressed;
  final String tooltip;

  const _ActivityButton({
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onPressed,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: isActive
                    ? Theme.of(context).colorScheme.primary
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Icon(
            isActive ? activeIcon : icon,
            color: isActive
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).textTheme.bodySmall?.color,
            size: 24,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/editor_tabs_controller.dart';
import '../../application/bottom_panel_controller.dart';
import '../../app/theme/theme_provider.dart';

class StatusBar extends ConsumerWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeTab = ref.watch(editorTabsProvider).activeTab;
    final themeMode = ref.watch(themeModeProvider);
    final panelState = ref.watch(bottomPanelProvider);

    return Container(
      height: 24,
      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.15),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          InkWell(
            onTap: () {
              ref.read(bottomPanelProvider.notifier).togglePanel();
            },
            child: Row(
              children: [
                Icon(
                  panelState.isOpen
                      ? Icons.keyboard_arrow_down
                      : Icons.keyboard_arrow_up,
                  size: 14,
                ),
                const SizedBox(width: 4),
                const Text('Terminal', style: TextStyle(fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          if (activeTab != null) ...[
            Text(activeTab.title,
                style:
                    const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            const SizedBox(width: 8),
            Text('(${activeTab.language.toUpperCase()})',
                style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
          const Spacer(),
          const Text('Ln 1, Col 1', style: TextStyle(fontSize: 11)),
          const SizedBox(width: 12),
          const Text('UTF-8', style: TextStyle(fontSize: 11)),
          const SizedBox(width: 12),
          Text(themeMode == ThemeMode.dark ? 'Dark' : 'Light',
              style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}

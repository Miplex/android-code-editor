import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/bottom_panel_controller.dart';
import '../../domain/models/bottom_panel_state.dart';

class BottomPanel extends ConsumerWidget {
  const BottomPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final panelState = ref.watch(bottomPanelProvider);

    if (!panelState.isOpen) {
      return const SizedBox.shrink();
    }

    return Container(
      height: panelState.height,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(
          top: BorderSide(color: Theme.of(context).dividerColor, width: 1),
        ),
      ),
      child: Column(
        children: [
          // Panel Header Tabs & Controls
          Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Theme.of(context).cardColor.withValues(alpha: 0.8),
            child: Row(
              children: [
                _PanelTabButton(
                  title: 'Problems',
                  isActive: panelState.activeTab == BottomPanelTab.problems,
                  onTap: () => ref
                      .read(bottomPanelProvider.notifier)
                      .setActiveTab(BottomPanelTab.problems),
                ),
                _PanelTabButton(
                  title: 'Output',
                  isActive: panelState.activeTab == BottomPanelTab.output,
                  onTap: () => ref
                      .read(bottomPanelProvider.notifier)
                      .setActiveTab(BottomPanelTab.output),
                ),
                _PanelTabButton(
                  title: 'Debug Console',
                  isActive: panelState.activeTab == BottomPanelTab.debugConsole,
                  onTap: () => ref
                      .read(bottomPanelProvider.notifier)
                      .setActiveTab(BottomPanelTab.debugConsole),
                ),
                _PanelTabButton(
                  title: 'Terminal',
                  isActive: panelState.activeTab == BottomPanelTab.terminal,
                  onTap: () => ref
                      .read(bottomPanelProvider.notifier)
                      .setActiveTab(BottomPanelTab.terminal),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, size: 16),
                  onPressed: () =>
                      ref.read(bottomPanelProvider.notifier).setOpen(false),
                  tooltip: 'Close Panel',
                  constraints:
                      const BoxConstraints(minWidth: 24, minHeight: 24),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Panel Content Body
          Expanded(
            child: Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              padding: const EdgeInsets.all(12),
              child: _buildPanelContent(panelState.activeTab),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPanelContent(BottomPanelTab tab) {
    switch (tab) {
      case BottomPanelTab.terminal:
        return const SelectableText(
          '\$ codelite-mobile terminal ready.\nType commands or use PRoot runtime (Phase 6).',
          style: TextStyle(fontFamily: 'monospace', fontSize: 12),
        );
      case BottomPanelTab.problems:
        return const Center(
            child: Text('No problems detected in workspace.',
                style: TextStyle(color: Colors.grey)));
      case BottomPanelTab.output:
        return const SelectableText(
          '[CodeLite Output] Initialized workspace successfully.',
          style: TextStyle(fontFamily: 'monospace', fontSize: 12),
        );
      case BottomPanelTab.debugConsole:
        return const SelectableText(
          '[Debug Console] Waiting for debug target...',
          style: TextStyle(fontFamily: 'monospace', fontSize: 12),
        );
    }
  }
}

class _PanelTabButton extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _PanelTabButton({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive
                ? Theme.of(context).textTheme.bodyLarge?.color
                : Colors.grey,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/editor_tabs_controller.dart';
import 'breadcrumb_nav.dart';

class EditorWorkspace extends ConsumerWidget {
  const EditorWorkspace({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editorState = ref.watch(editorTabsProvider);
    final tabs = editorState.tabs;
    final activeTab = editorState.activeTab;

    if (tabs.isEmpty) {
      return Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.code,
                  size: 64, color: Theme.of(context).disabledColor),
              const SizedBox(height: 16),
              Text(
                'No Editors Open',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Select a file from the project explorer to start editing.',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        // Tabs Header
        Container(
          height: 38,
          color: Theme.of(context).cardColor,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: tabs.map((tab) {
              final isActive = tab.id == editorState.activeTabId;
              return InkWell(
                onTap: () {
                  ref.read(editorTabsProvider.notifier).setActiveTab(tab.id);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: isActive
                        ? Theme.of(context).scaffoldBackgroundColor
                        : Colors.transparent,
                    border: Border(
                      top: BorderSide(
                        color: isActive
                            ? Theme.of(context).colorScheme.primary
                            : Colors.transparent,
                        width: 2,
                      ),
                      right: BorderSide(
                          color: Theme.of(context).dividerColor, width: 1),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        tab.title,
                        style: TextStyle(
                          fontSize: 13,
                          color: isActive
                              ? Theme.of(context).textTheme.bodyLarge?.color
                              : Theme.of(context).textTheme.bodySmall?.color,
                          fontWeight:
                              isActive ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (tab.isDirty)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                        )
                      else
                        InkWell(
                          onTap: () {
                            ref
                                .read(editorTabsProvider.notifier)
                                .closeTab(tab.id);
                          },
                          child: const Icon(Icons.close, size: 14),
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        // Breadcrumbs
        const BreadcrumbNav(),
        const Divider(height: 1),
        // Active Editor Content Preview (Placeholder for Phase 2 Custom Editor Core)
        Expanded(
          child: Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: activeTab == null
                ? const Center(child: Text('No active tab'))
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Gutter / Line Numbers Placeholder
                      Container(
                        width: 48,
                        color:
                            Theme.of(context).cardColor.withValues(alpha: 0.3),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Column(
                          children: List.generate(
                            20,
                            (i) => Padding(
                              padding: const EdgeInsets.only(bottom: 4.0),
                              child: Text(
                                '${i + 1}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.color,
                                  fontFamily: 'monospace',
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const VerticalDivider(width: 1),
                      // Content
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: SelectableText(
                            activeTab.contentPreview,
                            style: const TextStyle(
                              fontSize: 13,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

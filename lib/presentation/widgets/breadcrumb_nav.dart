import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/editor_tabs_controller.dart';

class BreadcrumbNav extends ConsumerWidget {
  const BreadcrumbNav({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeTab = ref.watch(editorTabsProvider).activeTab;
    final pathSegments = activeTab != null
        ? activeTab.path.split('/').where((s) => s.isNotEmpty).toList()
        : ['workspace'];

    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: Theme.of(context).cardColor.withValues(alpha: 0.2),
      child: Row(
        children: [
          for (int i = 0; i < pathSegments.length; i++) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Icon(Icons.chevron_right, size: 14, color: Colors.grey),
              ),
            Text(
              pathSegments[i],
              style: TextStyle(
                fontSize: 12,
                color: i == pathSegments.length - 1
                    ? Theme.of(context).textTheme.bodyLarge?.color
                    : Theme.of(context).textTheme.bodySmall?.color,
                fontWeight: i == pathSegments.length - 1
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

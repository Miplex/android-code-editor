import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codelite_mobile/application/workspace_controller.dart';
import 'package:codelite_mobile/application/bottom_panel_controller.dart';
import 'package:codelite_mobile/domain/models/bottom_panel_state.dart';

void main() {
  test('WorkspaceNotifier toggles explorer visibility', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(workspaceProvider).isExplorerVisible, true);
    container.read(workspaceProvider.notifier).toggleExplorer();
    expect(container.read(workspaceProvider).isExplorerVisible, false);
  });

  test('BottomPanelNotifier toggles panel', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(bottomPanelProvider).isOpen, false);
    container.read(bottomPanelProvider.notifier).togglePanel();
    expect(container.read(bottomPanelProvider).isOpen, true);
    expect(
        container.read(bottomPanelProvider).activeTab, BottomPanelTab.terminal);
  });
}

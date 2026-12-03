import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codelite_mobile/application/explorer_controller.dart';

void main() {
  test('ExplorerNotifier creates and deletes files in workspace', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final initialCount = container.read(explorerProvider).length;
    expect(initialCount, greaterThan(0));

    // Create a new file
    container
        .read(explorerProvider.notifier)
        .createFile('/workspace/lib', 'new_file.dart');

    // Check that it was created (lib directory has children)
    final nodes = container.read(explorerProvider);
    final libNode = nodes.firstWhere((n) => n.name == 'lib');
    expect(libNode.children?.any((c) => c.name == 'new_file.dart'), true);

    // Delete the file
    container
        .read(explorerProvider.notifier)
        .deleteNode('/workspace/lib/new_file.dart');
    final updatedLibNode =
        container.read(explorerProvider).firstWhere((n) => n.name == 'lib');
    expect(
        updatedLibNode.children?.any((c) => c.name == 'new_file.dart'), false);
  });
}

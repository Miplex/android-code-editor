import 'package:flutter/foundation.dart';

enum BottomPanelTab { terminal, problems, output, debugConsole }

@immutable
class BottomPanelState {
  final bool isOpen;
  final BottomPanelTab activeTab;
  final double height;

  const BottomPanelState({
    this.isOpen = false,
    this.activeTab = BottomPanelTab.terminal,
    this.height = 200.0,
  });

  BottomPanelState copyWith({
    bool? isOpen,
    BottomPanelTab? activeTab,
    double? height,
  }) {
    return BottomPanelState(
      isOpen: isOpen ?? this.isOpen,
      activeTab: activeTab ?? this.activeTab,
      height: height ?? this.height,
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/bottom_panel_state.dart';

class BottomPanelNotifier extends StateNotifier<BottomPanelState> {
  BottomPanelNotifier() : super(const BottomPanelState());

  void togglePanel() {
    state = state.copyWith(isOpen: !state.isOpen);
  }

  void setOpen(bool isOpen) {
    state = state.copyWith(isOpen: isOpen);
  }

  void setActiveTab(BottomPanelTab tab) {
    state = state.copyWith(activeTab: tab, isOpen: true);
  }

  void setHeight(double height) {
    state = state.copyWith(height: height.clamp(100.0, 500.0));
  }
}

final bottomPanelProvider =
    StateNotifierProvider<BottomPanelNotifier, BottomPanelState>((ref) {
  return BottomPanelNotifier();
});

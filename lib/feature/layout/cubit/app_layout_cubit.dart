import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'app_layout_state.dart';

/// Cubit for managing app layout navigation state
class AppLayoutCubit extends Cubit<AppLayoutState> {
  AppLayoutCubit() : super(const AppLayoutState.initial());

  /// Change the current navigation index
  void changeTab(int index) {
    if (index >= 0 && index < 5) {
      emit(AppLayoutState.tabChanged(index));
    }
  }

  /// Navigate to home tab
  void goToHome() {
    emit(const AppLayoutState.tabChanged(0));
  }

  /// Navigate to packages tab
  void goToPackages() {
    emit(const AppLayoutState.tabChanged(2));
  }

  /// Navigate to offers tab
  void goToOffers() {
    emit(const AppLayoutState.tabChanged(1));
  }

  /// Navigate to insights tab
  void goToInsights() {
    emit(const AppLayoutState.tabChanged(3));
  }

  /// Navigate to profile tab
  void goToProfile() {
    emit(const AppLayoutState.tabChanged(4));
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_template/feature/layout/cubit/app_notification_state.dart';

/// Cubit for managing app-wide notification permission state
class AppNotificationCubit extends Cubit<AppNotificationState> {
  AppNotificationCubit({required SharedPreferences sharedPreferences})
      : _sharedPreferences = sharedPreferences,
        super(const AppNotificationState());

  final SharedPreferences _sharedPreferences;
  static const String _notificationPermissionKey = 'notification_permission_requested';

  /// Initial check for notification permission status
  Future<void> checkPermissionStatus() async {
    final alreadyRequested = _sharedPreferences.getBool(_notificationPermissionKey) ?? false;
    emit(state.copyWith(
      isChecking: false,
      showPermissionView: !alreadyRequested,
    ));
  }

  /// Mark permission request as completed (viewed)
  Future<void> completePermissionRequest() async {
    await _sharedPreferences.setBool(_notificationPermissionKey, true);
    emit(state.copyWith(showPermissionView: false));
  }
}

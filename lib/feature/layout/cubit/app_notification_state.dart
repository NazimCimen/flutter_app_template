import 'package:equatable/equatable.dart';

/// State for managing notification permission visibility and checking status
final class AppNotificationState extends Equatable {
  const AppNotificationState({
    this.isChecking = true,
    this.showPermissionView = false,
  });

  /// True when checked for permission status initially
  final bool isChecking;

  /// True when notification permission view should be displayed
  final bool showPermissionView;

  AppNotificationState copyWith({
    bool? isChecking,
    bool? showPermissionView,
  }) {
    return AppNotificationState(
      isChecking: isChecking ?? this.isChecking,
      showPermissionView: showPermissionView ?? this.showPermissionView,
    );
  }

  @override
  List<Object?> get props => [isChecking, showPermissionView];
}

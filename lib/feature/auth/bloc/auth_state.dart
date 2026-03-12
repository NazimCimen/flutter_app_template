part of 'auth_cubit.dart';

/// AuthState represents the login flow states.
sealed class AuthStates extends Equatable {
  const AuthStates();

  const factory AuthStates.initial() = AuthInitial;
  const factory AuthStates.loading() = AuthLoading;
  const factory AuthStates.socialLoading() = AuthSocialLoading;
  const factory AuthStates.success() = AuthSuccess;
  const factory AuthStates.socialSuccess() = AuthSocialSuccess;
  const factory AuthStates.passwordResetSent() = AuthPasswordResetSent;
  const factory AuthStates.failure(String message, {String? errorCode}) =
      AuthFailure;

  @override
  List<Object?> get props => <Object?>[];
}

final class AuthInitial extends AuthStates {
  const AuthInitial();
}

final class AuthLoading extends AuthStates {
  const AuthLoading();
}

final class AuthSocialLoading extends AuthStates {
  const AuthSocialLoading();
}

final class AuthSuccess extends AuthStates {
  const AuthSuccess();
}

final class AuthSocialSuccess extends AuthStates {
  const AuthSocialSuccess();
}

final class AuthPasswordResetSent extends AuthStates {
  const AuthPasswordResetSent();
}

final class AuthFailure extends AuthStates {
  final String message;
  final String? errorCode;
  const AuthFailure(this.message, {this.errorCode});

  @override
  List<Object?> get props => <Object?>[message, errorCode];
}

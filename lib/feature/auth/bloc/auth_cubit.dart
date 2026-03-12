import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/data/repository/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthStates> {
  final AuthRepository authRepository;
  AuthCubit({required this.authRepository}) : super(const AuthStates.initial());

  Future<void> login({required String email, required String password}) async {
    if (state is AuthLoading) return;
    emit(const AuthStates.loading());

    final res = await authRepository.login(email: email, password: password);
    res.fold(
      (l) => emit(AuthStates.failure(l.errorMessage ?? StringConstants.unExpectedError, errorCode: l.errorCode)),
      (_) => emit(const AuthStates.success()),
    );
  }

  Future<void> signup({required String fullName, required String email, required String password}) async {
    if (state is AuthLoading) return;
    emit(const AuthStates.loading());
    final res = await authRepository.signup(fullName: fullName, email: email, password: password);
    res.fold(
      (l) => emit(AuthStates.failure(l.errorMessage ?? StringConstants.unExpectedError, errorCode: l.errorCode)),
      (_) => emit(const AuthStates.success()),
    );
  }

  Future<void> signInWithGoogle() async {
    if (state is AuthSocialLoading) return;
    emit(const AuthStates.socialLoading());
    final res = await authRepository.signInWithGoogle();
    res.fold(
      (l) => emit(AuthStates.failure(l.errorMessage ?? StringConstants.unExpectedError, errorCode: l.errorCode)),
      (_) => emit(const AuthStates.socialSuccess()),
    );
  }

  Future<void> signInWithApple() async {
    if (state is AuthSocialLoading) return;
    emit(const AuthStates.socialLoading());

    final res = await authRepository.signInWithApple();
    res.fold(
      (l) => emit(AuthStates.failure(l.errorMessage ?? StringConstants.unExpectedError, errorCode: l.errorCode)),
      (_) => emit(const AuthStates.socialSuccess()),
    );
  }

  Future<void> sendVerificationEmail({required String email}) async {
    await authRepository.sendVerificationEmail(email: email);
  }

  Future<void> logout() async {
    await authRepository.logout();
  }

  Future<bool> deleteAccount() async {
    emit(const AuthStates.loading());

    final res = await authRepository.deleteAccount();
    return res.fold(
      (l) {
        emit(AuthStates.failure(l.errorMessage ?? StringConstants.unExpectedError, errorCode: l.errorCode));
        return false;
      },
      (_) {
        emit(const AuthStates.success());
        return true;
      },
    );
  }

  Future<void> resetPassword(String email) async {
    if (state is AuthLoading) return;
    emit(const AuthStates.loading());

    final res = await authRepository.resetPasswordForEmail(email: email);
    res.fold(
      (l) => emit(AuthStates.failure(l.errorMessage ?? StringConstants.unExpectedError, errorCode: l.errorCode)),
      (_) => emit(const AuthStates.passwordResetSent()),
    );
  }

  Future<void> updatePassword(String newPassword) async {
    if (state is AuthLoading) return;
    emit(const AuthStates.loading());

    final res = await authRepository.updateUserPassword(newPassword: newPassword);
    res.fold(
      (l) => emit(AuthStates.failure(l.errorMessage ?? StringConstants.unExpectedError, errorCode: l.errorCode)),
      (_) => emit(const AuthStates.success()),
    );
  }
}

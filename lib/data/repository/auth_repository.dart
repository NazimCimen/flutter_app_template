import 'package:dartz/dartz.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/connection/network_info.dart';
import 'package:flutter_template/core/error/failure.dart';
import 'package:flutter_template/data/data_source/remote/auth_service.dart';

abstract class AuthRepository {
  /// Creates a new user account with email and password
  Future<Either<Failure, void>> signup({required String email, required String password, required String fullName});

  /// Signs in user with email and password
  Future<Either<Failure, void>> login({required String email, required String password});
  Future<Either<Failure, void>> signInWithGoogle();
  Future<Either<Failure, void>> signInWithApple();

  Future<Either<Failure, void>> sendVerificationEmail({required String email});
  Future<Either<Failure, void>> resetPasswordForEmail({required String email});

  /// Update user password
  Future<Either<Failure, void>> updateUserPassword({required String newPassword});

  /// Logs out the current user and handles the result.
  Future<Either<Failure, void>> logout();

  /// Delete user account
  Future<Either<Failure, void>> deleteAccount();
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthService _service;
  final INetworkInfo _networkInfo;
  AuthRepositoryImpl({required AuthService service, required INetworkInfo networkInfo})
    : _service = service,
      _networkInfo = networkInfo;

  @override
  Future<Either<Failure, void>> login({required String email, required String password}) async {
    if (await _networkInfo.currentConnectivityResult) {
      return _service.login(email: email, password: password);
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }

  @override
  Future<Either<Failure, void>> signup({
    required String fullName,
    required String email,
    required String password,
  }) async {
    if (await _networkInfo.currentConnectivityResult) {
      final response = await _service.signup(email: email, password: password, fullName: fullName);
      if (response.isRight()) {
        return _service.login(email: email, password: password);
      }
      return response;
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }

  @override
  Future<Either<Failure, void>> signInWithGoogle() async {
    if (await _networkInfo.currentConnectivityResult) {
      return _service.signInWithGoogle();
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }

  @override
  Future<Either<Failure, void>> signInWithApple() async {
    if (await _networkInfo.currentConnectivityResult) {
      return _service.signInWithApple();
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }

  @override
  Future<Either<Failure, void>> updateUserPassword({required String newPassword}) async {
    if (await _networkInfo.currentConnectivityResult) {
      return _service.updateUserPassword(newPassword: newPassword);
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }

  @override
  Future<Either<Failure, void>> sendVerificationEmail({required String email}) async {
    if (await _networkInfo.currentConnectivityResult) {
      return _service.sendVerificationEmail(email: email);
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }

  @override
  Future<Either<Failure, void>> resetPasswordForEmail({required String email}) async {
    if (await _networkInfo.currentConnectivityResult) {
      return _service.resetPasswordForEmail(email: email);
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    if (await _networkInfo.currentConnectivityResult) {
      return _service.logout();
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    if (await _networkInfo.currentConnectivityResult) {
      return _service.deleteAccount();
    } else {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
  }
}

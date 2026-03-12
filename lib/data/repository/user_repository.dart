import 'package:dartz/dartz.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/connection/network_info.dart';
import 'package:flutter_template/core/error/failure.dart';
import 'package:flutter_template/data/data_source/remote/user_service.dart';
import 'package:flutter_template/data/model/user_model.dart';

abstract class UserRepository {
  Future<Either<Failure, UserModel>> getUser();
  Future<Either<Failure, void>> changePassword({required String currentPassword, required String newPassword});
  Future<Either<Failure, UserModel?>> updateUser({required UserModel user});
}

class UserRepositoryImpl implements UserRepository {
  final UserService _userService;
  final INetworkInfo _networkInfo;
  UserRepositoryImpl({required UserService userService, required INetworkInfo networkInfo})
    : _userService = userService,
      _networkInfo = networkInfo;

  @override
  Future<Either<Failure, UserModel>> getUser() async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _userService.getUser();
  }

  @override
  Future<Either<Failure, void>> changePassword({required String currentPassword, required String newPassword}) async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _userService.changePassword(currentPassword: currentPassword, newPassword: newPassword);
  }

  @override
  Future<Either<Failure, UserModel?>> updateUser({required UserModel user}) async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _userService.updateUser(user: user);
  }
}

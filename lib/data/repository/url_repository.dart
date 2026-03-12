import 'package:dartz/dartz.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/connection/network_info.dart';
import 'package:flutter_template/core/error/failure.dart';
import 'package:flutter_template/data/data_source/remote/url_service.dart';

abstract class UrlRepository {
  /// Launch email
  Future<Either<Failure, bool>> launchEmail();

  /// Launch privacy policy
  Future<Either<Failure, bool>> launchPrivacyPolicy();

  /// Launch terms and conditions
  Future<Either<Failure, bool>> launchTermsConditions();

  /// Launch delete account form
  Future<Either<Failure, bool>> launchDeleteAccountForm();

  /// Launch url
  Future<Either<Failure, bool>> launchUrl(String url);

  /// Launch application store
  Future<Either<Failure, bool>> launchStore();

  /// Launch instagram
  Future<Either<Failure, bool>> launchInstagram();

  /// Share application link
  Future<void> shareApp();
}

class UrlRepositoryImpl implements UrlRepository {
  final UrlService _urlService;
  final INetworkInfo _networkInfo;
  UrlRepositoryImpl({required UrlService urlService, required INetworkInfo networkInfo})
    : _urlService = urlService,
      _networkInfo = networkInfo;

  @override
  Future<Either<Failure, bool>> launchEmail() async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _urlService.launchEmail();
  }

  @override
  Future<Either<Failure, bool>> launchPrivacyPolicy() async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _urlService.launchPrivacyPolicy();
  }

  @override
  Future<Either<Failure, bool>> launchTermsConditions() async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _urlService.launchTermsConditions();
  }

  @override
  Future<Either<Failure, bool>> launchDeleteAccountForm() async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _urlService.launchDeleteAccountForm();
  }

  @override
  Future<Either<Failure, bool>> launchUrl(String url) async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _urlService.launchUrl(url);
  }

  @override
  Future<Either<Failure, bool>> launchStore() async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _urlService.launchStore();
  }

  @override
  Future<Either<Failure, bool>> launchInstagram() async {
    if (!await _networkInfo.currentConnectivityResult) {
      return Left(ConnectionFailure(errorMessage: StringConstants.noInternetConnectionAvailable));
    }
    return _urlService.launchInstagram();
  }

  @override
  Future<void> shareApp() async {
    return _urlService.shareApp();
  }
}

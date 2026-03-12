import 'package:dartz/dartz.dart';
import 'package:flutter_template/app/common/constants/app_constants.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/error/failure.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

/// Url service for the app
abstract class UrlService {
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

  /// Launch store
  Future<Either<Failure, bool>> launchStore();

  /// Launch instagram
  Future<Either<Failure, bool>> launchInstagram();

  /// Share app
  Future<void> shareApp();
}

class UrlServiceImpl implements UrlService {
  @override
  Future<Either<Failure, bool>> launchEmail() async {
    try {
      final emailUrl = Uri(
        scheme: 'mailto',
        path: AppContants.contactMail,
        query: 'subject=${StringConstants.mailSubject}&body=${StringConstants.mailBody}',
      );

      if (await url_launcher.canLaunchUrl(emailUrl)) {
        final launched = await url_launcher.launchUrl(emailUrl, mode: url_launcher.LaunchMode.externalApplication);
        return Right(launched);
      } else {
        return Left(ConnectionFailure(errorMessage: StringConstants.errorEmailAppNotFound));
      }
    } catch (e) {
      return Left(UnKnownFaliure(errorMessage: StringConstants.errorOccurred));
    }
  }

  @override
  Future<Either<Failure, bool>> launchPrivacyPolicy() async {
    return _launchWebUrl(AppContants.privacyPolicyUrl);
  }

  @override
  Future<Either<Failure, bool>> launchTermsConditions() async {
    return _launchWebUrl(AppContants.termsUrl);
  }

  @override
  Future<Either<Failure, bool>> launchDeleteAccountForm() async {
    return _launchWebUrl(AppContants.deleteAccountFormUrl);
  }

  @override
  Future<Either<Failure, bool>> launchUrl(String url) async {
    return _launchWebUrl(url);
  }

  @override
  Future<Either<Failure, bool>> launchStore() async {
    // Determine platform and use correct URL
    // For now we use Play Store as primary
    return _launchWebUrl(AppContants.playStoreUrl);
  }

  @override
  Future<Either<Failure, bool>> launchInstagram() async {
    return _launchWebUrl(AppContants.instagramUrl);
  }

  @override
  Future<void> shareApp() async {
    await Share.share(StringConstants.shareMessage);
  }

  Future<Either<Failure, bool>> _launchWebUrl(String urlString) async {
    try {
      final url = Uri.parse(urlString);

      if (await url_launcher.canLaunchUrl(url)) {
        final launched = await url_launcher.launchUrl(url, mode: url_launcher.LaunchMode.externalApplication);
        return Right(launched);
      } else {
        return Left(ConnectionFailure(errorMessage: StringConstants.errorUrlLaunchFailed));
      }
    } on FormatException {
      return Left(UnKnownFaliure(errorMessage: StringConstants.errorUrlLaunchFailed));
    } catch (e) {
      return Left(UnKnownFaliure(errorMessage: StringConstants.errorOccurred));
    }
  }
}

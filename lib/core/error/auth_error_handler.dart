import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/error/failure.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthErrorHandler {
  static Failure handleAuthException(AuthException e) {
    switch (e.code) {
      case 'invalid_credentials':
      case 'invalid_grant':
        return AuthFailure(errorMessage: StringConstants.errorInvalidCredentials, errorCode: e.code);

      case 'email_not_confirmed':
        return AuthFailure(errorMessage: StringConstants.errorEmailNotConfirmed, errorCode: e.code);

      case 'user_already_exists':
        return AuthFailure(errorMessage: StringConstants.errorUserAlreadyExists, errorCode: e.code);

      case 'weak_password':
        return AuthFailure(errorMessage: StringConstants.errorWeakPassword, errorCode: e.code);

      case 'too_many_requests':
        return AuthFailure(errorMessage: StringConstants.errorTooManyRequests, errorCode: e.code);

      case 'unexpected_failure':
        return AuthFailure(errorMessage: StringConstants.errorOccurred, errorCode: e.code);

      default:
        return AuthFailure(errorMessage: StringConstants.errorOccurred, errorCode: e.code);
    }
  }
}

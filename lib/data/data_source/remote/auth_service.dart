import 'package:dartz/dartz.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/error/auth_error_handler.dart';
import 'package:flutter_template/core/error/failure.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:crypto/crypto.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart';

abstract class AuthService {
  /// Creates a new user account with email and password.
  /// Also sends email verification if possible.
  Future<Either<Failure, void>> signup({required String email, required String password, required String fullName});

  /// Signs in user with email and password.
  Future<Either<Failure, void>> login({required String email, required String password});

  Future<Either<Failure, void>> signInWithGoogle();

  Future<Either<Failure, void>> signInWithApple();

  Future<Either<Failure, void>> sendVerificationEmail({required String email});

  Future<Either<Failure, void>> resetPasswordForEmail({required String email});

  Future<Either<Failure, void>> updateUserPassword({required String newPassword});

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, void>> deleteAccount();
}

class AuthServiceImpl implements AuthService {
  AuthServiceImpl({required GoogleSignIn googleSignIn, required SupabaseClient supabase})
    : _googleSignIn = googleSignIn,
      _supabase = supabase;
  final GoogleSignIn _googleSignIn;
  final SupabaseClient _supabase;

  @override
  Future<Either<Failure, void>> signup({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        emailRedirectTo: 'devcode://mail-verification',
        data: {'full_name': fullName},
      );
      if (response.user != null) {
        return right(null);
      }
      return left(AuthFailure(errorMessage: StringConstants.errorSignupFailed));
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    }
  }

  @override
  Future<Either<Failure, void>> login({required String email, required String password}) async {
    try {
      final response = await _supabase.auth.signInWithPassword(email: email, password: password);
      if (response.user != null) return right(null);
      return left(ServerFailure(errorMessage: StringConstants.errorLoginFailed));
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    }
  }

  @override
  Future<Either<Failure, void>> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return left(ServerFailure(errorMessage: StringConstants.errorGoogleSignInCancelled));
      }
      final googleAuth = await googleUser.authentication;
      final accessToken = googleAuth.accessToken;
      final idToken = googleAuth.idToken;
      if (accessToken == null) {
        return left(ServerFailure(errorMessage: StringConstants.errorGoogleSignInFailed));
      }
      if (idToken == null) {
        return left(ServerFailure(errorMessage: StringConstants.errorGoogleSignInFailed));
      }
      final response = await _supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );
      if (response.user != null) {
        return right(null);
      }
      return left(AuthFailure(errorMessage: StringConstants.errorGoogleSignInFailed));
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    } catch (e) {
      return left(AuthFailure(errorMessage: StringConstants.errorGoogleSignInFailed));
    }
  }

  @override
  Future<Either<Failure, void>> updateUserPassword({required String newPassword}) async {
    try {
      final response = await _supabase.auth.updateUser(UserAttributes(password: newPassword));
      if (response.user != null) return right(null);
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    } catch (e) {
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    }
  }

  @override
  Future<Either<Failure, void>> sendVerificationEmail({required String email}) async {
    try {
      await _supabase.auth.resend(type: OtpType.signup, email: email, emailRedirectTo: 'devcode://mail-verification');
      return right(null);
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    } catch (e) {
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    }
  }

  @override
  Future<Either<Failure, void>> resetPasswordForEmail({required String email}) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email, redirectTo: 'devcode://reset-password');
      return right(null);
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    } catch (e) {
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _supabase.auth.signOut();
      return right(null);
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    } catch (e) {
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        return left(ServerFailure(errorMessage: StringConstants.errorUserSessionNotFound));
      }

      final accessToken = _supabase.auth.currentSession?.accessToken;
      if (accessToken == null) {
        return left(ServerFailure(errorMessage: StringConstants.errorUserSessionNotFound));
      }

      // Call Edge Function to delete user (requires admin privileges)
      final response = await _supabase.functions.invoke(
        'delete-user',
        headers: {'Authorization': 'Bearer $accessToken'},
      );

      if (response.status != 200) {
        return left(ServerFailure(errorMessage: StringConstants.errorAccountDeletionFailed));
      }

      // Sign out after successful deletion
      await _supabase.auth.signOut();

      return right(null);
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    } catch (e) {
      return left(ServerFailure(errorMessage: StringConstants.errorOccurred));
    }
  }

  @override
  Future<Either<Failure, void>> signInWithApple() async {
    try {
      final rawNonce = _supabase.auth.generateRawNonce();
      final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
        nonce: hashedNonce,
      );

      final idToken = credential.identityToken;
      if (idToken == null) {
        return left(AuthFailure(errorMessage: StringConstants.errorAppleSignInFailed));
      }

      final response = await _supabase.auth.signInWithIdToken(
        provider: OAuthProvider.apple,
        idToken: idToken,
        nonce: rawNonce,
      );

      if (response.user != null) {
        // İsim sadece ilk girişte gelir.
        final fullName = (credential.givenName != null || credential.familyName != null)
            ? '${credential.givenName ?? ''} ${credential.familyName ?? ''}'.trim()
            : null;

        if (fullName != null && fullName.isNotEmpty) {
          try {
            // Bu güncelleme veritabanındaki trigger'ı (UPDATE kısmını) tetikleyecek
            // ve public.user tablosundaki isim "User" olmaktan kurtulacak.
            await _supabase.auth.updateUser(UserAttributes(data: {'full_name': fullName}));
          } catch (e) {
            debugPrint('Error updating Apple metadata: $e');
          }
        }
        return right(null);
      }

      return left(AuthFailure(errorMessage: StringConstants.errorAppleSignInFailed));
    } on AuthException catch (e) {
      return left(AuthErrorHandler.handleAuthException(e));
    } catch (e) {
      return left(AuthFailure(errorMessage: StringConstants.errorAppleSignInFailed));
    }
  }
}

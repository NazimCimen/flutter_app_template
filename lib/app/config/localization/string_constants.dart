import 'package:flutter/material.dart';

/// String constants for the app
@immutable
final class StringConstants {
  const StringConstants._();

  /// App name
  static String get appName => 'FLUTTER TEMPLATE';

  // ============================================================================
  // NOTIFICATION
  // ============================================================================
  static String get dailyLocalNotiTitle => 'Daily Notification Title';
  static String get dailyLocalNotiBody => 'Daily Notification Body';
  static String get notificationPermissionTitle => 'Enable Notifications';
  static String get notificationPermissionDesc => 'Allow notifications for important updates and reminders.';
  static String get notificationPermissionAllow => 'Allow';
  static String get notificationPermissionDeny => 'Not Now';

  // ============================================================================
  // COMMON UI TEXTS
  // ============================================================================
  static String get errorLabel => 'Error';
  static String get cancel => 'Cancel';
  static String get confirm => 'Confirm';
  static String get tryAgain => 'Retry';
  static String get continueButton => 'Continue';
  static String get cancelButton => 'Cancel';
  static String get search => 'Search';
  static String get enable => 'Enable';
  static String get disable => 'Disable';
  static String get create => 'Create';
  static String get skip => 'Skip';
  static String get edit => 'Edit';
  static String get delete => 'Delete';
  static String get shareMessage => 'Check out Flutter Template! Professional offers in seconds.';
  static String get mailSubject => 'About Flutter Template App';
  static String get mailBody => 'Hello,\n\nI am contacting you regarding:';
  static String get close => 'Close';

  // ============================================================================
  // ERROR MESSAGES
  // ============================================================================
  static String get noInternetConnectionAvailable => 'No Internet Connection';
  static String get errorOccurred => 'An error occurred';
  static String get errorLoginFailed => 'Sign in failed';
  static String get unExpectedError => 'An unexpected error occurred';
  static String get errorAuthenticationRequired => 'Authentication required';
  static String get errorConnectionTimeout => 'Connection timeout';
  static String get errorUserSessionNotFound => 'User session not found';
  static String get errorAccountDeletionFailed => 'Account deletion failed';
  static String get checkInternetConnectionAndTryAgain => 'Please check your internet connection and try again.';
  static String get errorEmailAppNotFound => 'Email app not found';
  static String get errorUrlLaunchFailed => 'Could not open link';
  static String get errorIncorrectPassword => 'Incorrect password';
  static String get errorInvalidCredentials => 'Invalid email or password';
  static String get errorEmailNotConfirmed => 'Your email address is not verified. Please check your inbox.';
  static String get errorUserAlreadyExists => 'This user already exists';
  static String get errorWeakPassword => 'Password is too weak';
  static String get errorTooManyRequests => 'Too many requests. Please wait.';
  static String get errorSignupFailed => 'Registration failed';
  static String get errorGoogleSignInCancelled => 'Google sign-in cancelled';
  static String get errorGoogleSignInFailed => 'Google sign-in failed';
  static String get errorAppleSignInFailed => 'Apple sign-in failed';

  // ============================================================================
  // VALIDATION MESSAGES
  // ============================================================================
  static String get validationNameRequired => 'Full name is required';
  static String get validationNameInvalid => 'Please enter a valid full name';
  static String get validationEmailRequired => 'Email is required';
  static String get validationEmailInvalid => 'Please enter a valid email address';
  static String get validationPasswordRequired => 'Password is required';
  static String get validationPasswordMinLength => 'Password must be at least 6 characters';

  // ============================================================================
  // AUTH FEATURE
  // ============================================================================
  static String get loginTitle => 'Welcome';
  static String get loginSubtitle => 'Sign in to your account and discover';
  static String get emailLabel => 'Email Address';
  static String get passwordLabel => 'Password';
  static String get forgotPassword => 'Forgot Password';
  static String get loginButton => 'Sign In';
  static String get noAccount => "Don't have an account? ";
  static String get signUp => 'Sign Up';
  static String get signUpTitle => 'Join us';
  static String get signUpSubtitle => 'Create smart offers in minutes';
  static String get nameLabel => 'Full Name';
  static String get termsAgreement => 'Terms of Use';
  static String get termsAcceptance => ' I have read and accept.';
  static String get signUpButton => 'Sign Up';
  static String get signWithGoogle => 'Continue with Google';
  static String get signWithApple => 'Continue with Apple';
  static String get alreadyHaveAccount => 'Already have an account? ';
  static String get continueWithoutAccount => 'Continue without account';
  static String get successfullySignedIn => 'Welcome!';
  static String get pleaseAcceptTerms => 'You need to accept the terms of use to continue.';
  static String get authOrDivider => 'OR';
  static String get authGoogleSigningIn => 'Signing in with Google...';
  static String get signupSuccess => "Registration completed. Let's get started!";
  static String get emailVerificationSuccess => 'Email successfully verified!';
  static String get emailVerificationResendSuccess => 'Verification email resent';
  static String emailVerificationResendTimer(String time) => 'Resend ($time)';
  static String get forgotPasswordTitle => 'Reset Password';
  static String get forgotPasswordSubtitle => 'Enter your email address and we will send you a reset link.';
  static String get forgotPasswordWarning =>
      'For your security, please open the incoming link on the same device you are using this application.';
  static String get sendResetLink => 'Send Reset Link';
  static String get sendVerificationEmail => 'Send Verification Email';
  static String get loginSuccess => 'Login Successful';
  static String get resetPasswordSuccess => 'Password reset email sent';
  static String get passwordChangedSuccess => 'Password changed successfully';
  static String get emailVerificationCheckTitle => 'Check your email';
  static String get emailVerificationSentTo1 => 'We have sent an email to ';
  static String get emailVerificationSentTo2 => ' with a link to verify your account.';
  static String get emailVerificationFrom => 'From';
  static String get emailVerificationSpamCheck => 'Don\'t forget to check your spam folder!';
  static String get emailVerificationResendBtn => 'Resend Verification Email';
  static String get socialLoginLoadingMessage => 'Signing in...';
  static String get welcomeTitle => 'Welcome!';
  static String get welcomeSubtitle => 'Glad to see you again.';
  static String get pleaseWait => 'Please wait...';

  // ============================================================================
  // ONBOARD FEATURE
  // ============================================================================
  static String get onboardGetStarted => "Let's Start";
  static String get onboardPage1Title => 'Onboard Page 1 Title';
  static String get onboardPage1Subtitle => 'Onboard Page 1 Subtitle';
  static String get onboardPage2Title => 'Onboard Page 2 Title';
  static String get onboardPage2Subtitle => 'Onboard Page 2 Subtitle';
  static String get onboardPage3Title => 'Onboard Page 3 Title';
  static String get onboardPage3Subtitle => 'Onboard Page 3 Subtitle';
  static String get onboardSwipeBack => 'Swipe Back';
  static String get onboardStart => 'Start';
  static String get continueText => 'Continue';
  static String get onboardSkip => 'Skip';

  // ============================================================================
  // PROFILE FEATURE
  // ============================================================================
  static String get logoutConfirmationTitle => 'Sign Out';
  static String get logoutConfirmationMessage => 'Are you sure you want to sign out?';
  static String get deleteAccountConfirmationMessage =>
      'Are you sure you want to permanently delete your account? This action cannot be undone and all your data will be lost.';
  static String get profileLogout => 'Sign Out';
  static String get profileTitle => 'Profile';
  static String get profileTheme => 'Theme';
  static String get profileLanguage => 'Language';
  static String get profileNotifications => 'Notifications';
  static String get profileTermsOfService => 'Terms of Service';
  static String get profilePrivacyPolicy => 'Privacy Policy';
  static String get profileContactSupport => 'Support';
  static String get profileDeleteAccount => 'Delete Account';
}

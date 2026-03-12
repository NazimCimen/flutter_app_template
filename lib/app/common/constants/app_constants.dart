import 'package:flutter/material.dart';

/// App constants for the app
@immutable
final class AppContants {
  const AppContants._();
  static const String appName = 'Lingzy';
  static const String contactMail = 'contact.lingzy@gmail.com';
  static const String defaultArticleImage =
      'https://firebasestorage.googleapis.com/v0/b/english-reading-app-prod.firebasestorage.app/o/default_image.jpg?alt=media&token=a5e24d67-f5bf-4a80-8310-6999cdd1fadd';

  /// URLs for privacy policy and terms of service
  static const String privacyPolicyUrl = 'https://www.nazimcimen.com/privacy_policy_lingzy.html';

  /// Terms of service URL
  static const String termsUrl = 'https://www.nazimcimen.com/terms_conditions_lingzy.html';
  // Account deletion form link
  static const String deleteAccountFormUrl = 'https://forms.gle/AvGrHLG3KqkrnG796';

  static const String playStoreUrl = 'https://play.google.com/store/apps/details?id=com.lingzy.app';

  static const String appStoreUrl = 'https://apps.apple.com/app/lingzy/id123456789';

  static const String instagramUrl = 'https://www.instagram.com/lingzy.app/';

  static const List<String> partOfSpeechOptions = [
    'noun',
    'verb',
    'adjective',
    'adverb',
    'pronoun',
    'preposition',
    'conjunction',
    'interjection',
    'article',
    'determiner',
  ];
}

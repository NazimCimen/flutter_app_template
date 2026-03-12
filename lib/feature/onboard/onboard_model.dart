import 'package:flutter/material.dart';

class OnboardPage {
  final String title;
  final String subtitle;
  final String? image;
  final IconData icon;

  OnboardPage({
    required this.title,
    required this.subtitle,
    this.image,
    required this.icon,
  });
}

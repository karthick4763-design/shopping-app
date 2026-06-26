import 'package:flutter/material.dart';
import 'app_theme.dart';

class AppTextStyle {
  static const TextStyle title = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppTheme.text,
  );

  static const TextStyle heading = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppTheme.text,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppTheme.text,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 14,
    color: AppTheme.subtitle,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppTheme.onPrimary,
  );
}
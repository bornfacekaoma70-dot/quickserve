import 'package:flutter/material.dart';

/// Central colour palette for QuickServe.
/// `abstract final class` means it only holds constants and can't be instantiated.
abstract final class AppColors {
  // Brand colours (from the project specification)
  static const Color primary = Color(0xFF163A5F);
  static const Color secondary = Color(0xFF2F80ED);
  static const Color background = Color(0xFFF7F9FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF172B4D);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color success = Color(0xFF16A34A);

  // Supporting colours
  static const Color border = Color(0xFFE5E7EB);
  static const Color primaryTint = Color(0xFFE8F0FA);
  static const Color error = Color(0xFFDC2626);
  static const Color warning = Color(0xFFD97706);

  /// Used only on the WhatsApp contact button.
  static const Color whatsapp = Color(0xFF25D366);
}
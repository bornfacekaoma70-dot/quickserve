import 'package:flutter/material.dart';

/// Spacing follows a 4-point grid so layouts stay visually consistent.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Corner radii: modest and consistent, avoiding over-rounded cards.
abstract final class AppRadius {
  static const BorderRadius field = BorderRadius.all(Radius.circular(8));
  static const BorderRadius button = BorderRadius.all(Radius.circular(8));
  static const BorderRadius card = BorderRadius.all(Radius.circular(12));
}
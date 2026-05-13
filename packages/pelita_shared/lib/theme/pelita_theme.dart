import 'package:flutter/material.dart';
import 'tokens.dart';
import 'typography.dart';

ThemeData pelitaTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: PColors.cream,
    colorScheme: const ColorScheme.light(
      primary: PColors.flame,
      onPrimary: PColors.night,
      secondary: PColors.night,
      onSecondary: PColors.cream,
      surface: PColors.cream,
      onSurface: PColors.ink,
      error: PColors.brick,
      onError: PColors.white,
    ),
    textTheme: TextTheme(
      bodyLarge: PType.sans(size: 16),
      bodyMedium: PType.sans(size: 14, color: PColors.ink2),
      bodySmall: PType.sans(size: 12, color: PColors.mute),
      labelMedium: PType.eyebrow(),
      titleLarge: PType.serif(size: 22, weight: FontWeight.w500),
      titleMedium: PType.serif(size: 18, weight: FontWeight.w500),
      headlineMedium: PType.serif(size: 28, weight: FontWeight.w500),
      headlineLarge: PType.serif(size: 32, weight: FontWeight.w500),
    ),
    splashFactory: InkRipple.splashFactory,
    splashColor: PColors.flameWash,
    highlightColor: Colors.transparent,
  );
}

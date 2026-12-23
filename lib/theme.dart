import 'package:flutter/material.dart';

class NuColors {
  static const purple = Color(0xFF820AD1);
  static const purpleLight = Color(0xFF9A3FE0);
  static const button = Color(0xFF6A1FA8);
  static const background = Colors.black;
  static const surface = Color(0xFF262626);
  static const header = Color(0xFF2A2A2A);
  static const border = Color(0xFF333333);
  static const divider = Color(0xFF1F1F1F);
  static const textSecondary = Color(0xFFB3B3B3);
  static const green = Color(0xFF5CC46B);
  static const bannerBg = Color(0xFF2D2A72);
  static const bannerAccent = Color(0xFFB98BFF);
}

ThemeData buildNuTheme() {
  final base = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: NuColors.purple,
      brightness: Brightness.dark,
      surface: NuColors.background,
    ),
    scaffoldBackgroundColor: NuColors.background,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: Colors.white,
      displayColor: Colors.white,
    ),
  );
}

String formatBRL(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final intPart = parts[0].replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+$)'),
    (m) => '${m[1]}.',
  );
  return 'R\$ $intPart,${parts[1]}';
}

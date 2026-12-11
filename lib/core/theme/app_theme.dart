import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Color principal de UserMaster.
  static const Color primary = Color(0xFF3F51B5);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      );
}

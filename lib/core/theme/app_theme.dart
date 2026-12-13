import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const forest = Color(0xFF294B38);
  static const ivory = Color(0xFFF8F4E8);
  static const sand = Color(0xFFDCC7A2);
  static const clay = Color(0xFF438F89);
  static const midnight = Color(0xFF172E28);

  static ThemeData get light => _build(false);
  static ThemeData get dark => _build(true);

  static ThemeData _build(bool dark) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: forest,
          brightness: dark ? Brightness.dark : Brightness.light,
        ).copyWith(
          primary: dark ? sand : forest,
          onPrimary: dark ? midnight : Colors.white,
          primaryContainer: dark
              ? const Color(0xFF344B40)
              : const Color(0xFFDDE9D8),
          onPrimaryContainer: dark ? ivory : forest,
          secondary: clay,
          secondaryContainer: dark
              ? const Color(0xFF59483B)
              : const Color(0xFFF1E0BD),
          onSecondaryContainer: dark ? ivory : midnight,
          surface: dark ? midnight : ivory,
          onSurface: dark ? ivory : midnight,
          surfaceContainerLow: dark
              ? const Color(0xFF22342D)
              : const Color(0xFFFFFCF4),
          surfaceContainerHighest: dark
              ? const Color(0xFF30423A)
              : const Color(0xFFEEECE1),
          outline: dark ? const Color(0xFF65766A) : const Color(0xFFB5BCAF),
        );

    final base = ThemeData(useMaterial3: true, colorScheme: scheme);

    final body = base.textTheme.apply(fontFamily: 'Manrope');

    final typography = body.copyWith(
      displayLarge: TextStyle(
        fontFamily: 'PlayfairDisplay',
        fontSize: 52,
        color: scheme.onSurface,
      ),
      displayMedium: TextStyle(
        fontFamily: 'PlayfairDisplay',
        fontSize: 42,
        color: scheme.onSurface,
      ),
      displaySmall: TextStyle(
        fontFamily: 'PlayfairDisplay',
        fontSize: 36,
        color: scheme.onSurface,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'PlayfairDisplay',
        fontSize: 30,
        fontWeight: FontWeight.w500,
        color: scheme.onSurface,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'PlayfairDisplay',
        fontSize: 25,
        color: scheme.onSurface,
      ),
      titleLarge: TextStyle(
        fontFamily: 'PlayfairDisplay',
        fontSize: 23,
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
    );

    return base.copyWith(
      textTheme: typography,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        contentPadding: const EdgeInsets.all(18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primaryContainer,
        elevation: 0,
        height: 72,
      ),
    );
  }
}

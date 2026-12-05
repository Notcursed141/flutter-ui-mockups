import 'package:material_ui/material_ui.dart';

/// Общая палитра и тема приложения-галереи.
class AppTheme {
  const AppTheme._();

  static const Color background = Color(0xFFF4F1EA);
  static const Color surface = Colors.white;
  static const Color ink = Color(0xFF24272D);
  static const Color muted = Color(0xFF797D84);
  static const Color line = Color(0xFFE6E1D7);
  static const Color teal = Color(0xFF1595A3);
  static const Color indigo = Color(0xFF4E5AE2);
  static const Color coral = Color(0xFFEB6D78);
  static const Color pink = Color(0xFFF2C7D1);

  static ThemeData light() {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: teal,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      splashFactory: InkRipple.splashFactory,
      textSelectionTheme: const TextSelectionThemeData(cursorColor: teal),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        contentTextStyle: TextStyle(color: Colors.white, fontSize: 14),
      ),
    );
  }
}

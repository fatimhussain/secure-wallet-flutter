import 'package:material_ui/material_ui.dart';

/// Light and dark themes for the app.
///
/// Both are generated from one seed colour, so the palette stays
/// consistent and accessible in either mode.
abstract final class AppTheme {
  /// Brand colour that every other colour in the scheme is derived from.
  static const Color _seed = Colors.teal;

  /// Theme used when the device is in light mode.
  static ThemeData get light => _build(Brightness.light);

  /// Theme used when the device is in dark mode.
  static ThemeData get dark => _build(Brightness.dark);

  /// Builds a theme for [brightness].
  ///
  /// Shared component styles live here so light and dark never drift apart.
  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
    );
    return ThemeData(
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: scheme.surface,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );
  }
}

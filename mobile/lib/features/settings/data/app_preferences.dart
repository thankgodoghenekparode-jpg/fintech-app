import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final appThemeModeProvider =
    StateNotifierProvider<AppThemeModeController, ThemeMode>(
  (ref) => AppThemeModeController(),
);

class AppThemeModeController extends StateNotifier<ThemeMode> {
  AppThemeModeController() : super(ThemeMode.light) {
    _restore();
  }

  static const _key = 'settings.theme_mode';
  static const _storage = FlutterSecureStorage();

  Future<void> _restore() async {
    try {
      final stored = await _storage.read(key: _key);
      state = switch (stored) {
        'system' => ThemeMode.system,
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.light,
      };
    } catch (_) {
      // Keep the light default when local preferences cannot be read.
    }
  }

  Future<void> setThemeMode(ThemeMode value) async {
    final previous = state;
    state = value;
    try {
      await _storage.write(key: _key, value: value.name);
    } catch (_) {
      state = previous;
      rethrow;
    }
  }
}

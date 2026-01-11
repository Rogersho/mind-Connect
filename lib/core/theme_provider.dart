import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_provider.g.dart';

@riverpod
class ThemeNotifier extends _$ThemeNotifier {
  static const _themeKey = 'theme_mode';

  @override
  Future<ThemeMode> build() async {
    final prefs = await SharedPreferences.getInstance();
    final mode = prefs.getString(_themeKey);
    return _parseThemeMode(mode);
  }

  Future<void> toggleTheme() async {
    final current = state.value ?? ThemeMode.system;
    final next = current == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

    state = AsyncValue.data(next);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, next.toString());
  }

  ThemeMode _parseThemeMode(String? mode) {
    if (mode == ThemeMode.dark.toString()) return ThemeMode.dark;
    if (mode == ThemeMode.light.toString()) return ThemeMode.light;
    return ThemeMode.system;
  }
}

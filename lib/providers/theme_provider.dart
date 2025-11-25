// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';

import '../models/calculator_settings.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  final StorageService _storage;
  CalculatorSettings _settings;

  ThemeProvider(this._storage, this._settings);

  CalculatorSettings get settings => _settings;

  ThemeMode get themeMode {
    switch (_settings.themeMode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
      default:
        return ThemeMode.system;
    }
  }

  void updateSettings(CalculatorSettings newSettings) {
    _settings = newSettings;
    _storage.saveSettings(_settings);
    notifyListeners();
  }

  void changeTheme(AppThemeMode mode) {
    updateSettings(_settings.copyWith(themeMode: mode));
  }

  void changeAngleMode(AngleMode mode) {
    updateSettings(_settings.copyWith(angleMode: mode));
  }

  void changePrecision(int p) {
    updateSettings(_settings.copyWith(decimalPrecision: p));
  }

  void changeHistorySize(int size) {
    updateSettings(_settings.copyWith(historySize: size));
  }

  void toggleHaptic(bool value) {
    updateSettings(_settings.copyWith(haptic: value));
  }

  void toggleSound(bool value) {
    updateSettings(_settings.copyWith(sound: value));
  }
}

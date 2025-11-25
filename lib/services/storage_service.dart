// lib/services/storage_service.dart
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/calculation_history.dart';
import '../models/calculator_settings.dart';

class StorageService {
  static const _historyKey = 'calc_history';
  static const _settingsKey = 'calc_settings';

  Future<void> saveHistory(List<CalculationHistory> items) async {
    final prefs = await SharedPreferences.getInstance();
    final listJson = items.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_historyKey, listJson);
  }

  Future<List<CalculationHistory>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final listJson = prefs.getStringList(_historyKey) ?? [];
    return listJson
        .map((s) => CalculationHistory.fromJson(jsonDecode(s)))
        .toList();
  }

  Future<void> saveSettings(CalculatorSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }

  Future<CalculatorSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_settingsKey);
    if (data == null) return const CalculatorSettings();
    return CalculatorSettings.fromJson(jsonDecode(data));
  }
}

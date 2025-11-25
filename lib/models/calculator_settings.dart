// lib/models/calculator_settings.dart
import '../utils/constants.dart';

enum AngleMode { deg, rad }

enum AppThemeMode { light, dark, system }

class CalculatorSettings {
  final AppThemeMode themeMode;
  final AngleMode angleMode;
  final int decimalPrecision;
  final int historySize;
  final bool haptic;
  final bool sound;

  const CalculatorSettings({
    this.themeMode = AppThemeMode.system,
    this.angleMode = AngleMode.deg,
    this.decimalPrecision = defaultPrecision,
    this.historySize = maxHistoryDefault,
    this.haptic = true,
    this.sound = false,
  });

  CalculatorSettings copyWith({
    AppThemeMode? themeMode,
    AngleMode? angleMode,
    int? decimalPrecision,
    int? historySize,
    bool? haptic,
    bool? sound,
  }) {
    return CalculatorSettings(
      themeMode: themeMode ?? this.themeMode,
      angleMode: angleMode ?? this.angleMode,
      decimalPrecision: decimalPrecision ?? this.decimalPrecision,
      historySize: historySize ?? this.historySize,
      haptic: haptic ?? this.haptic,
      sound: sound ?? this.sound,
    );
  }

  Map<String, dynamic> toJson() => {
    'themeMode': themeMode.index,
    'angleMode': angleMode.index,
    'decimalPrecision': decimalPrecision,
    'historySize': historySize,
    'haptic': haptic,
    'sound': sound,
  };

  factory CalculatorSettings.fromJson(Map<String, dynamic> json) {
    return CalculatorSettings(
      themeMode: AppThemeMode.values[json['themeMode'] as int],
      angleMode: AngleMode.values[json['angleMode'] as int],
      decimalPrecision: json['decimalPrecision'] as int,
      historySize: json['historySize'] as int,
      haptic: json['haptic'] as bool,
      sound: json['sound'] as bool,
    );
  }
}

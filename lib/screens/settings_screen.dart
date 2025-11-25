// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/calculator_settings.dart';
import '../providers/theme_provider.dart';
import '../providers/calculator_provider.dart';
import '../providers/history_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final calcProvider = context.read<CalculatorProvider>();
    final historyProvider = context.read<HistoryProvider>();

    final settings = themeProvider.settings;

    void updateSettings(CalculatorSettings newSettings) {
      themeProvider.updateSettings(newSettings);
      calcProvider.updateSettings(newSettings);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Giao diện',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          RadioListTile<AppThemeMode>(
            title: const Text('Light'),
            value: AppThemeMode.light,
            groupValue: settings.themeMode,
            onChanged: (value) {
              if (value == null) return;
              updateSettings(settings.copyWith(themeMode: value));
            },
          ),
          RadioListTile<AppThemeMode>(
            title: const Text('Dark'),
            value: AppThemeMode.dark,
            groupValue: settings.themeMode,
            onChanged: (value) {
              if (value == null) return;
              updateSettings(settings.copyWith(themeMode: value));
            },
          ),
          RadioListTile<AppThemeMode>(
            title: const Text('System'),
            value: AppThemeMode.system,
            groupValue: settings.themeMode,
            onChanged: (value) {
              if (value == null) return;
              updateSettings(settings.copyWith(themeMode: value));
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Thiết lập tính toán',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Angle mode'),
            subtitle: Text(
              settings.angleMode == AngleMode.deg
                  ? 'Degrees (DEG)'
                  : 'Radians (RAD)',
            ),
            trailing: DropdownButton<AngleMode>(
              value: settings.angleMode,
              onChanged: (value) {
                if (value == null) return;
                updateSettings(settings.copyWith(angleMode: value));
              },
              items: const [
                DropdownMenuItem(value: AngleMode.deg, child: Text('Degrees')),
                DropdownMenuItem(value: AngleMode.rad, child: Text('Radians')),
              ],
            ),
          ),
          ListTile(
            title: const Text('Số chữ số thập phân'),
            trailing: DropdownButton<int>(
              value: settings.decimalPrecision,
              onChanged: (value) {
                if (value == null) return;
                updateSettings(settings.copyWith(decimalPrecision: value));
              },
              items: List.generate(9, (index) {
                final v = index + 2; // 2..10
                return DropdownMenuItem(value: v, child: Text('$v'));
              }),
            ),
          ),
          ListTile(
            title: const Text('Số dòng lưu trong lịch sử'),
            trailing: DropdownButton<int>(
              value: settings.historySize,
              onChanged: (value) {
                if (value == null) return;
                updateSettings(settings.copyWith(historySize: value));
              },
              items: const [
                DropdownMenuItem(value: 25, child: Text('25')),
                DropdownMenuItem(value: 50, child: Text('50')),
                DropdownMenuItem(value: 100, child: Text('100')),
              ],
            ),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Tương tác',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          SwitchListTile(
            title: const Text('Haptic feedback'),
            subtitle: const Text('Rung nhẹ khi bấm nút (nếu thiết bị hỗ trợ)'),
            value: settings.haptic,
            onChanged: (value) {
              updateSettings(settings.copyWith(haptic: value));
            },
          ),
          SwitchListTile(
            title: const Text('Sound effects'),
            subtitle: const Text('Âm thanh click khi bấm nút'),
            value: settings.sound,
            onChanged: (value) {
              updateSettings(settings.copyWith(sound: value));
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Dữ liệu',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text('Xoá toàn bộ lịch sử'),
            onTap: () async {
              final ok =
                  await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Xoá lịch sử'),
                      content: const Text(
                        'Bạn có chắc muốn xoá toàn bộ lịch sử tính toán không?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(false),
                          child: const Text('Huỷ'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(true),
                          child: const Text('Xoá'),
                        ),
                      ],
                    ),
                  ) ??
                  false;

              if (ok) {
                historyProvider.clear();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Đã xoá toàn bộ lịch sử tính toán.'),
                    ),
                  );
                }
              }
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

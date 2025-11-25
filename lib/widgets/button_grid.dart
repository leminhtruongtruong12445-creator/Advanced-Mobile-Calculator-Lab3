// lib/widgets/button_grid.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/calculator_mode.dart';
import '../providers/calculator_provider.dart';
import '../providers/history_provider.dart';
import '../providers/theme_provider.dart';
import 'calculator_button.dart';

class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key});

  List<String> _basicButtons() => [
    'C',
    'CE',
    '%',
    '÷',
    '7',
    '8',
    '9',
    '×',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '±',
    '0',
    '.',
    '=',
  ];

  List<String> _scientificButtons() => [
    '2nd',
    'sin',
    'cos',
    'tan',
    'Ln',
    'log',
    'MC',
    'MR',
    'M+',
    'M-',
    '(',
    ')',
    'x²',
    '√',
    'x^y',
    '⌫',
    'C',
    'CE',
    '7',
    '8',
    '9',
    '÷',
    '%',
    '±',
    '4',
    '5',
    '6',
    '×',
    'π',
    'e',
    '1',
    '2',
    '3',
    '-',
    'Ans',
    '=',
    '0',
    '.',
    '',
    '',
    '',
    '',
  ];

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    final history = context.read<HistoryProvider>();
    final settings = context.read<ThemeProvider>().settings;

    final buttons = switch (calc.mode) {
      CalculatorMode.basic => _basicButtons(),
      CalculatorMode.scientific => _scientificButtons(),
      CalculatorMode.programmer => _basicButtons(), // tạm dùng lại
    };

    final crossAxisCount = calc.mode == CalculatorMode.basic ? 4 : 6;

    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
      ),
      itemCount: buttons.length,
      itemBuilder: (context, index) {
        final label = buttons[index];
        if (label.isEmpty) return const SizedBox.shrink();

        final isEqual = label == '=';
        final isDanger = label == 'C' || label == 'CE';
        final isPrimary = ['+', '-', '×', '÷'].contains(label);

        return CalculatorButton(
          label: label,
          isPrimary: isPrimary,
          isDanger: isDanger,
          isEqual: isEqual,
          onTap: () {
            if (label == '=') {
              calc.calculate();
              if (calc.error == null && calc.expression.isNotEmpty) {
                history.add(
                  calc.expression,
                  calc.result,
                  maxSize: settings.historySize,
                );
              }
            } else {
              calc.onButtonPressed(label);
            }
          },
        );
      },
    );
  }
}

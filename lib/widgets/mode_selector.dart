// lib/widgets/mode_selector.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/calculator_mode.dart';
import '../providers/calculator_provider.dart';

class ModeSelector extends StatelessWidget {
  const ModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    final theme = Theme.of(context);

    Widget buildChip(String text, CalculatorMode mode) {
      final selected = calc.mode == mode;
      return ChoiceChip(
        label: Text(text),
        selected: selected,
        onSelected: (_) => context.read<CalculatorProvider>().changeMode(mode),
        labelStyle: theme.textTheme.bodyMedium?.copyWith(
          color: selected
              ? theme.colorScheme.onPrimary
              : theme.colorScheme.onSurface,
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildChip('Basic', CalculatorMode.basic),
        const SizedBox(width: 8),
        buildChip('Scientific', CalculatorMode.scientific),
        const SizedBox(width: 8),
        buildChip('Programmer', CalculatorMode.programmer),
      ],
    );
  }
}

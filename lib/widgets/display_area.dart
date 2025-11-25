// lib/widgets/display_area.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/calculator_provider.dart';

class DisplayArea extends StatelessWidget {
  const DisplayArea({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    final theme = Theme.of(context);

    return GestureDetector(
      onHorizontalDragEnd: (_) {
        calc.onButtonPressed('⌫');
      },
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        alignment: Alignment.bottomRight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SingleChildScrollView(
              reverse: true,
              scrollDirection: Axis.horizontal,
              child: Text(
                calc.expression.isEmpty ? '0' : calc.expression,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: theme.hintColor,
                ),
                textAlign: TextAlign.right,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              calc.result,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.right,
            ),
            if (calc.error != null) ...[
              const SizedBox(height: 4),
              Text(
                calc.error!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

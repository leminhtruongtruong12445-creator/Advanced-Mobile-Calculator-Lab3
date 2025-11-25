// lib/utils/calculator_logic.dart
import 'package:intl/intl.dart';

import '../models/calculator_settings.dart';
import 'expression_parser.dart';

class CalculatorLogic {
  static String evaluateExpression(
    String expression, {
    AngleMode angleMode = AngleMode.deg,
    int precision = 4,
  }) {
    final value = ExpressionParser.evaluate(expression, angleMode: angleMode);

    final formatter = NumberFormat()
      ..maximumFractionDigits = precision
      ..minimumFractionDigits = 0;

    return formatter.format(value);
  }
}

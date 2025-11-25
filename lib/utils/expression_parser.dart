// lib/utils/expression_parser.dart
import 'package:math_expressions/math_expressions.dart';

import '../models/calculator_settings.dart';

class ExpressionParser {
  static double evaluate(
    String expression, {
    AngleMode angleMode = AngleMode.deg,
  }) {
    // chuẩn hoá kí hiệu
    String exp = expression
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('π', 'pi');

    // Xử lý độ / rad cho sin, cos, tan
    if (angleMode == AngleMode.deg) {
      exp = exp.replaceAll('sin(', 'sin((pi/180)*');
      exp = exp.replaceAll('cos(', 'cos((pi/180)*');
      exp = exp.replaceAll('tan(', 'tan((pi/180)*');
    }

    // Ln -> ln
    exp = exp.replaceAll('Ln', 'ln');

    Parser p = Parser();
    ContextModel cm = ContextModel();

    Expression parsed = p.parse(exp);
    final result = parsed.evaluate(EvaluationType.REAL, cm);

    return result.toDouble();
  }
}

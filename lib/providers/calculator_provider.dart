// lib/providers/calculator_provider.dart
import 'package:flutter/material.dart';

import '../models/calculator_mode.dart';
import '../models/calculator_settings.dart';
import '../utils/calculator_logic.dart';

class CalculatorProvider extends ChangeNotifier {
  String _expression = '';
  String _result = '0';
  String? _error;
  double _memory = 0;
  CalculatorMode _mode = CalculatorMode.basic;
  AngleMode _angleMode = AngleMode.deg;
  int _precision = 4;

  String get expression => _expression;
  String get result => _result;
  String? get error => _error;
  CalculatorMode get mode => _mode;
  AngleMode get angleMode => _angleMode;
  bool get hasMemory => _memory != 0;

  void updateSettings(CalculatorSettings settings) {
    _angleMode = settings.angleMode;
    _precision = settings.decimalPrecision;
  }

  void changeMode(CalculatorMode newMode) {
    _mode = newMode;
    notifyListeners();
  }

  // Dùng khi chọn 1 dòng từ History
  void setFromHistory(String expression, String result) {
    _expression = expression;
    _result = result;
    _error = null;
    notifyListeners();
  }

  // xử lý tất cả nút trừ '=' (dấu bằng)
  void onButtonPressed(String label) {
    _error = null;

    switch (label) {
      case 'C':
        _clearAll();
        break;
      case 'CE':
        _clearEntry();
        break;
      case '⌫':
        _backspace();
        break;
      case '±':
        _toggleSign();
        break;
      case '%':
        _percent();
        break;
      // memory
      case 'MC':
        _memory = 0;
        notifyListeners();
        break;
      case 'MR':
        _appendNumber(_memory);
        break;
      case 'M+':
        _memory += double.tryParse(_result.replaceAll(',', '')) ?? 0;
        notifyListeners();
        break;
      case 'M-':
        _memory -= double.tryParse(_result.replaceAll(',', '')) ?? 0;
        notifyListeners();
        break;
      // scientific function
      case 'sin':
      case 'cos':
      case 'tan':
      case 'log':
      case 'Ln':
        _appendFunction(label);
        break;
      case 'x²':
        _square();
        break;
      case '√':
        _sqrt();
        break;
      case 'x^y':
        _appendOperator('^');
        break;
      case 'π':
        _expression += 'π';
        notifyListeners();
        break;
      case 'e':
        _expression += 'e';
        notifyListeners();
        break;
      case 'Ans':
        _appendAns();
        break;
      case '2nd':
        // bạn có thể mở rộng sau, tạm thời không làm gì
        break;
      default:
        if (_isDigit(label) || label == '.') {
          _appendDigitOrDot(label);
        } else if (_isOperator(label)) {
          _appendOperator(label);
        } else if (label == '(' || label == ')') {
          _expression += label;
          notifyListeners();
        }
    }
  }

  // được gọi khi bấm '='
  void calculate() {
    if (_expression.isEmpty) return;

    try {
      final res = CalculatorLogic.evaluateExpression(
        _expression,
        angleMode: _angleMode,
        precision: _precision,
      );
      _result = res;
      _error = null;
    } catch (e) {
      _error = 'Error';
    }
    notifyListeners();
  }

  // ===== helpers =====
  void _clearAll() {
    _expression = '';
    _result = '0';
    _error = null;
    notifyListeners();
  }

  void _clearEntry() {
    _expression = '';
    _error = null;
    notifyListeners();
  }

  void _backspace() {
    if (_expression.isNotEmpty) {
      _expression = _expression.substring(0, _expression.length - 1);
      notifyListeners();
    }
  }

  void _toggleSign() {
    if (_expression.isNotEmpty) {
      if (_expression.startsWith('-')) {
        _expression = _expression.substring(1);
      } else {
        _expression = '-$_expression';
      }
    } else if (_result != '0') {
      if (_result.startsWith('-')) {
        _result = _result.substring(1);
      } else {
        _result = '-$_result';
      }
    }
    notifyListeners();
  }

  void _percent() {
    try {
      final val = double.parse(_result.replaceAll(',', '')) / 100.0;
      _result = _trimTrailingZero(val);
      notifyListeners();
    } catch (_) {}
  }

  void _square() {
    if (_expression.isEmpty) return;
    _expression = '($_expression)^2';
    notifyListeners();
  }

  void _sqrt() {
    if (_expression.isEmpty) return;
    _expression = 'sqrt($_expression)';
    notifyListeners();
  }

  void _appendFunction(String func) {
    String f = func;
    if (f == 'Ln') f = 'ln';

    if (_expression.isEmpty ||
        _isOperator(_expression[_expression.length - 1]) ||
        _expression.endsWith('(')) {
      _expression += '$f(';
    } else {
      _expression += '×$f(';
    }
    notifyListeners();
  }

  void _appendDigitOrDot(String label) {
    if (label == '.') {
      // không cho 2 dấu . trong cùng 1 số
      final lastNumber = _getLastNumber();
      if (lastNumber.contains('.')) return;
    }
    _expression += label;
    notifyListeners();
  }

  void _appendOperator(String op) {
    String symbol = op;
    if (op == '×' || op == '÷' || op == '+' || op == '-' || op == '^') {
      symbol = op;
    }

    if (_expression.isEmpty) {
      if (symbol == '-' && _result != '0') {
        _expression = _result + symbol;
        notifyListeners();
      }
      return;
    }

    final last = _expression[_expression.length - 1];
    if (_isOperator(last)) {
      _expression = _expression.substring(0, _expression.length - 1) + symbol;
    } else {
      _expression += symbol;
    }
    notifyListeners();
  }

  void _appendNumber(double value) {
    final text = _trimTrailingZero(value);
    if (_expression.isEmpty ||
        _isOperator(_expression[_expression.length - 1])) {
      _expression += text;
    } else {
      _expression += '×$text';
    }
    notifyListeners();
  }

  void _appendAns() {
    final val = double.tryParse(_result.replaceAll(',', ''));
    if (val == null) return;
    _appendNumber(val);
  }

  String _getLastNumber() {
    final parts = _expression.split(RegExp(r'[+\-×÷^()]'));
    if (parts.isEmpty) return '';
    return parts.last;
  }

  String _trimTrailingZero(num value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    } else {
      return value.toString();
    }
  }

  bool _isDigit(String l) => '0123456789'.contains(l);

  bool _isOperator(String l) => '+-×÷^'.contains(l);
}

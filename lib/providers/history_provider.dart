// lib/providers/history_provider.dart
import 'package:flutter/material.dart';

import '../models/calculation_history.dart';
import '../services/storage_service.dart';

class HistoryProvider extends ChangeNotifier {
  final StorageService _storage;
  final int maxSizeDefault;

  List<CalculationHistory> _items = [];

  HistoryProvider(this._storage, {this.maxSizeDefault = 50});

  List<CalculationHistory> get items => List.unmodifiable(_items);

  Future<void> load() async {
    _items = await _storage.loadHistory();
    notifyListeners();
  }

  void add(String expression, String result, {int? maxSize}) {
    final historyItem = CalculationHistory(
      expression: expression,
      result: result,
      time: DateTime.now(),
    );

    _items.insert(0, historyItem);

    final limit = maxSize ?? maxSizeDefault;
    if (_items.length > limit) {
      _items = _items.sublist(0, limit);
    }

    _storage.saveHistory(_items);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _storage.saveHistory(_items);
    notifyListeners();
  }
}

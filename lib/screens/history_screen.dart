// lib/screens/history_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/history_provider.dart';
import '../providers/calculator_provider.dart';
import '../models/calculation_history.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final historyProvider = context.watch<HistoryProvider>();
    final items = historyProvider.items;

    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: items.isEmpty
          ? const Center(child: Text('Chưa có phép tính nào trong lịch sử.'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final CalculationHistory item = items[index];
                return ListTile(
                  title: Text(
                    item.expression,
                    style: const TextStyle(fontSize: 16),
                  ),
                  subtitle: Text(
                    '= ${item.result}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: Text(
                    '${item.time.hour.toString().padLeft(2, '0')}:${item.time.minute.toString().padLeft(2, '0')}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  onTap: () {
                    context.read<CalculatorProvider>().setFromHistory(
                      item.expression,
                      item.result,
                    );
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
      floatingActionButton: items.isEmpty
          ? null
          : FloatingActionButton.extended(
              icon: const Icon(Icons.delete_outline),
              label: const Text('Clear history'),
              onPressed: () async {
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
    );
  }
}

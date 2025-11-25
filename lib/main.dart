// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/calculator_settings.dart';
import 'providers/calculator_provider.dart';
import 'providers/history_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/calculator_screen.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = StorageService();
  final settings = await storage.loadSettings();

  runApp(MyApp(storage: storage, initialSettings: settings));
}

class MyApp extends StatelessWidget {
  final StorageService storage;
  final CalculatorSettings initialSettings;

  const MyApp({
    super.key,
    required this.storage,
    required this.initialSettings,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(storage, initialSettings),
        ),
        ChangeNotifierProvider(
          create: (_) => CalculatorProvider()..updateSettings(initialSettings),
        ),
        ChangeNotifierProvider(create: (_) => HistoryProvider(storage)..load()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Advanced Calculator',
            themeMode: themeProvider.themeMode,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            home: const CalculatorScreen(),
          );
        },
      ),
    );
  }
}

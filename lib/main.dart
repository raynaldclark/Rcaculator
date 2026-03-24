import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presenters/calculator_presenter.dart';
import 'views/calculator_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CalculatorPresenter(),
      child: MaterialApp(
        title: 'R计算器',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF007AFF),
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        ),
        home: const CalculatorScreen(),
      ),
    );
  }
}

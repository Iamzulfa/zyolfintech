import 'package:flutter/material.dart';
import 'package:zyolfintech/screens/topup_screen.dart';
import 'styles/design_system.dart';
import 'screens/home_screen.dart';
import 'screens/statistic_screen.dart';
import 'screens/transaction_detail_screen.dart';

void main() {
  runApp(const TPFinanceApp());
}

class TPFinanceApp extends StatelessWidget {
  const TPFinanceApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TP Finance Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: DesignSystem.bg,
        primaryColor: DesignSystem.primary,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: DesignSystem.primarySoft,
        ),
        textTheme: TextTheme(
          headlineLarge: DesignSystem.h1,
          headlineMedium: DesignSystem.h2,
          titleMedium: DesignSystem.subtitle1,
          bodyLarge: DesignSystem.body1,
          bodyMedium: DesignSystem.body2,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/statistic': (_) => const StatisticScreen(),
        '/tx_detail': (_) => const TransactionDetailScreen(),
        '/topup': (_) => const TopUpScreen(),
      },
    );
  }
}

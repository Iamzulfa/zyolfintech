import 'package:flutter/material.dart';
import '../styles/design_system.dart';
import '../widgets/global/transaction_card.dart';
import '../models/transaction_model.dart';
import '../utils/formatters.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final balance = 41379.00;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 100,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, Hilya!',
              style: DesignSystem.h2.copyWith(color: DesignSystem.textPrimary),
            ),
            Text('Welcome back', style: DesignSystem.body2),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.black54),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: DesignSystem.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: DesignSystem.primaryDark,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'YOUR BALANCE',
                    style: DesignSystem.caption.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    currency(balance, locale: 'en_US', symbol: '\$'),
                    style: DesignSystem.h1.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _actionIcon(Icons.sync_alt, 'Transfer'),
                      _actionIcon(Icons.arrow_downward, 'Withdraw'),
                      _actionIcon(Icons.show_chart, 'Invest'),
                      _actionIcon(
                        Icons.add,
                        'Top up',
                        onTap: () {
                          Navigator.pushNamed(context, '/topup');
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Recent transactions header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recent Transactions', style: DesignSystem.subtitle1),
                Text(
                  'See all',
                  style: DesignSystem.label.copyWith(
                    color: DesignSystem.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // List (scrollable)
            Expanded(
              child: ListView.builder(
                itemCount: dummyTransactions.length,
                itemBuilder: (context, i) {
                  final tx = dummyTransactions[i];
                  return GestureDetector(
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/tx_detail',
                      arguments: tx,
                    ),
                    child: TransactionCard(tx: tx),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: DesignSystem.primary,
        unselectedItemColor: DesignSystem.textMuted,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Card'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'Stat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        onTap: (i) {
          if (i == 2) Navigator.pushNamed(context, '/statistic');
        },
      ),
    );
  }

  Widget _actionIcon(IconData icon, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: DesignSystem.caption.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

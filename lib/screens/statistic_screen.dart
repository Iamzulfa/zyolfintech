
import 'package:flutter/material.dart';
import '../styles/design_system.dart';

class StatisticScreen extends StatelessWidget {
  const StatisticScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Placeholder for chart & breakdown
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Statistic', style: DesignSystem.h2.copyWith(color: DesignSystem.textPrimary)),
        leading: BackButton(color: DesignSystem.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                color: DesignSystem.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: DesignSystem.border),
              ),
              child: Column(
                children: [
                  // Minimal circular placeholder resembling doughnut chart
                  SizedBox(
                    width: 160,
                    height: 160,
                    child: Stack(
                      children: [
                        Center(child: Container(width: 160, height: 160, decoration: BoxDecoration(color: DesignSystem.primarySoft, shape: BoxShape.circle))),
                        Center(child: Container(width: 110, height: 110, decoration: BoxDecoration(color: DesignSystem.surface, shape: BoxShape.circle))),
                        Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Text('\$20,173.00', style: DesignSystem.h2),
                          Text('TOTAL INCOME', style: DesignSystem.caption),
                        ])),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Breakdown rows (static sample)
                  _breakdownRow('Monthly Salary', '\$10,086.50', '50%'),
                  _breakdownRow('Passive Income', '\$3,631.14', '18%'),
                  _breakdownRow('Freelance', '\$3,429.41', '17%'),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: DesignSystem.primary,
        unselectedItemColor: DesignSystem.textMuted,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Card'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'Stat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        onTap: (i) {
          if (i == 0) Navigator.popUntil(context, ModalRoute.withName('/'));
        },
      ),
    );
  }

  Widget _breakdownRow(String title, String amount, String percent) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: DesignSystem.body1),
          Row(children: [Text(amount, style: DesignSystem.body2), const SizedBox(width: 8), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: DesignSystem.primarySoft, borderRadius: BorderRadius.circular(12)), child: Text(percent, style: DesignSystem.caption))])
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';
import '../../models/transaction_model.dart';
import '../../styles/design_system.dart';
import '../../utils/formatters.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel tx;
  const TransactionCard({Key? key, required this.tx}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: DesignSystem.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: DesignSystem.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(backgroundColor: DesignSystem.primarySoft, child: Text(tx.title[0])),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tx.title, style: DesignSystem.body1),
                  Text(tx.subtitle, style: DesignSystem.body2),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                (tx.isPositive ? '+' : '-') + currency(tx.amount, locale: 'en_US', symbol: '\$'),
                style: DesignSystem.body1.copyWith(color: tx.isPositive ? DesignSystem.success : DesignSystem.textPrimary),
              ),
              Text(tx.date, style: DesignSystem.caption),
            ],
          ),
        ],
      ),
    );
  }
}

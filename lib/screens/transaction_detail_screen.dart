
import 'package:flutter/material.dart';
import '../styles/design_system.dart';
import '../models/transaction_model.dart';

class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tx = ModalRoute.of(context)!.settings.arguments as TransactionModel?;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: DesignSystem.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (tx != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: DesignSystem.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: DesignSystem.border)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Detail Transaction', style: DesignSystem.subtitle1),
                    const SizedBox(height: 12),
                    _row('Transaction ID', tx.id),
                    _row('Date', tx.date),
                    _row('Type', tx.subtitle),
                    _row('Nominal', '\$' + tx.amount.toStringAsFixed(2)),
                    _row('Status', tx.isPositive ? 'Success' : 'Completed'),
                  ],
                ),
              )
            else
              Center(child: Text('No data', style: DesignSystem.body1)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: DesignSystem.primary),
              child: Text('Back to Home', style: DesignSystem.label.copyWith(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: DesignSystem.body2),
          Text(value, style: DesignSystem.body1),
        ],
      ),
    );
  }
}

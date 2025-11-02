import 'package:flutter/material.dart';
import '../styles/design_system.dart';
import '../widgets/global/primary_button.dart';
import '../utils/formatters.dart';

class TopUpScreen extends StatefulWidget {
  const TopUpScreen({Key? key}) : super(key: key);

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  double currentBalance = 41379.00;
  double? selectedAmount;
  String? selectedMethod;

  final List<double> presetAmounts = [50, 100, 250, 500];
  final List<String> paymentMethods = [
    'Bank Transfer',
    'Credit Card',
    'OVO / GoPay',
    'Dana / ShopeePay'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Top Up Balance', style: DesignSystem.h2.copyWith(color: DesignSystem.textPrimary)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: DesignSystem.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Current balance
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
                  Text('Current Balance', style: DesignSystem.caption.copyWith(color: Colors.white70)),
                  const SizedBox(height: 6),
                  Text(currency(currentBalance, symbol: '\$'), style: DesignSystem.h1.copyWith(color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Amount presets
            Text('Select Amount', style: DesignSystem.subtitle1),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: presetAmounts.map((amount) {
                final isSelected = selectedAmount == amount;
                return ChoiceChip(
                  label: Text('\$${amount.toStringAsFixed(0)}'),
                  selected: isSelected,
                  selectedColor: DesignSystem.primary,
                  labelStyle: TextStyle(color: isSelected ? Colors.white : DesignSystem.textPrimary),
                  onSelected: (_) {
                    setState(() => selectedAmount = amount);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // Payment methods
            Text('Payment Method', style: DesignSystem.subtitle1),
            const SizedBox(height: 12),
            Column(
              children: paymentMethods.map((method) {
                final isSelected = selectedMethod == method;
                return GestureDetector(
                  onTap: () => setState(() => selectedMethod = method),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: isSelected ? DesignSystem.primarySoft : DesignSystem.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isSelected ? DesignSystem.primary : DesignSystem.border),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(method, style: DesignSystem.body1),
                        if (isSelected)
                          const Icon(Icons.check_circle, color: DesignSystem.primary),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const Spacer(),

            // Confirm button
            PrimaryButton(
              label: 'Confirm Top Up',
              onPressed: (selectedAmount != null && selectedMethod != null)
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Top up \$${selectedAmount!.toStringAsFixed(0)} via $selectedMethod successful!'),
                        backgroundColor: DesignSystem.success,
                      ));
                      Navigator.pop(context);
                    }
                  : null,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

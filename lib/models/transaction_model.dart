
class TransactionModel {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final String date;
  final bool isPositive;
  TransactionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.date,
    this.isPositive = false,
  });
}

final List<TransactionModel> dummyTransactions = [
  TransactionModel(id: 't1', title: 'YouTube', subtitle: 'Subscription Payment', amount: 15.00, date: '16 May 2024'),
  TransactionModel(id: 't2', title: 'Stripe', subtitle: 'Monthly Salary', amount: 3000.00, date: '15 May 2024', isPositive: true),
  TransactionModel(id: 't3', title: 'Google Play', subtitle: 'E-book Purchase', amount: 139.00, date: '14 May 2024'),
  TransactionModel(id: 't4', title: 'OVO', subtitle: 'Top Up E-Money', amount: 180.00, date: '18 May 2024'),
];

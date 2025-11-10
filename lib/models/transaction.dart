class TransactionModel {
  final String title;
  final String category;
  final double amount;
  final String date;
  final String? logoPath;

  TransactionModel({
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    this.logoPath,
  });
}

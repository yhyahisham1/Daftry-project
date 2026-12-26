class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String type;
  final String status;

  const TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
    required this.status,
  });
}
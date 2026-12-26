import '../models/transaction_model.dart';

class TransactionController {
  final List<TransactionModel> transactions = [
    TransactionModel(
      id: '1',
      title: 'Customer Payment',
      amount: 250.0,
      date: DateTime(2026, 12, 26),
      type: 'Income',
      status: 'Completed',
    ),
    TransactionModel(
      id: '2',
      title: 'Office Supplies',
      amount: 80.0,
      date: DateTime(2026, 12, 25),
      type: 'Expense',
      status: 'Completed',
    ),
    TransactionModel(
      id: '3',
      title: 'Invoice Payment',
      amount: 150.0,
      date: DateTime(2026, 12, 24),
      type: 'Income',
      status: 'Pending',
    ),
  ];

  List<TransactionModel> getTransactions() {
    return transactions;
  }

  List<TransactionModel> filterTransactions(String type) {
    if (type == 'All') {
      return transactions;
    }

    return transactions
        .where((item) => item.type == type)
        .toList();
  }
}
import '../models/transaction_model.dart';

class TransactionController {
  final List<TransactionModel> transactions = [
    TransactionModel(
      id: '1',
      title: 'دفعة عميل',
      amount: 250.0,
      date: DateTime(2026, 12, 26),
      type: 'Income',
      status: 'مكتملة',
    ),
    TransactionModel(
      id: '2',
      title: 'مستلزمات مكتبية',
      amount: 80.0,
      date: DateTime(2026, 12, 25),
      type: 'Expense',
      status: 'مكتملة',
    ),
    TransactionModel(
      id: '3',
      title: 'دفعة فاتورة',
      amount: 150.0,
      date: DateTime(2026, 12, 24),
      type: 'Income',
      status: 'قيد الانتظار',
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
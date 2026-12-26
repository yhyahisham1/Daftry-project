import 'package:flutter/material.dart';
import '../controllers/transaction_controller.dart';

class TransactionsHistory extends StatefulWidget {
  const TransactionsHistory({super.key});

  @override
  State<TransactionsHistory> createState() =>
      _TransactionsHistoryState();
}

class _TransactionsHistoryState
    extends State<TransactionsHistory> {
  final controller = TransactionController();
  String selectedType = 'All';

  @override
  Widget build(BuildContext context) {
    final transactions =
    controller.filterTransactions(selectedType);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('سجل المعاملات'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'معاملاتك',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: ['All', 'Income', 'Expense']
                  .map((type) => ChoiceChip(
                label: Text(type == 'All' ? 'الكل' : type == 'Income' ? 'الإيرادات' : 'المصروفات'),
                selected: selectedType == type,
                onSelected: (_) {
                  setState(() {
                    selectedType = type;
                  });
                },
              ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  final item = transactions[index];
                  final isIncome = item.type == 'Income';
                  final color = isIncome
                      ? Colors.green
                      : Colors.red;

                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(
                      bottom: 12,
                    ),
                    child: ListTile(
                      contentPadding:
                      const EdgeInsets.all(12),
                      leading: CircleAvatar(
                        backgroundColor:
                        color.withOpacity(0.1),
                        child: Icon(
                          isIncome
                              ? Icons.arrow_downward
                              : Icons.arrow_upward,
                          color: color,
                        ),
                      ),
                      title: Text(
                        item.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        '${item.date.day}/${item.date.month}/${item.date.year}\n${item.status}',
                      ),
                      trailing: Text(
                        '${isIncome ? '+' : '-'}\$${item.amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
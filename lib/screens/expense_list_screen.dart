import 'package:flutter/material.dart';
import '../widgets/expense_item.dart';

class ExpenseListScreen extends StatelessWidget {
  ExpenseListScreen({super.key});

  final List<Map<String, dynamic>> expenses = [
    {"title": "Jollibee Meal", "amount": 120.00, "date": "Mar 12"},
    {"title": "Milk Tea", "amount": 85.00, "date": "Mar 12"},
    {"title": "Jeepney Fare", "amount": 13.00, "date": "Mar 11"},
    {"title": "Rice & Grocery", "amount": 450.00, "date": "Mar 10"},
    {"title": "Cinema Ticket", "amount": 280.00, "date": "Mar 9"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expenses")),
      body: expenses.isEmpty
          ? _buildEmptyState()
          : ListView.separated(
              itemCount: expenses.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final expense = expenses[index];

                return ExpenseItem(
                  title: expense["title"],
                  amount: expense["amount"],
                  date: expense["date"],
                );
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text("No expenses yet", style: TextStyle(fontSize: 18)),
          SizedBox(height: 8),
          Text("Tap + to add one", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

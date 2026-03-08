import 'package:flutter/material.dart';

class ExpenseItem extends StatelessWidget {
  final String title;
  final double amount;
  final String date;

  const ExpenseItem({
    super.key,
    required this.title,
    required this.amount,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        title: Text(title),
        subtitle: Text(date),
        trailing: Text(
          "₱${amount.toStringAsFixed(2)}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}

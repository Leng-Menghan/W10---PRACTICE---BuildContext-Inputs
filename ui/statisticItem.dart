import 'package:flutter/material.dart';
import '../model/expense_model.dart';

class StatisticItem extends StatelessWidget {
  final ExpenseType type;
  final double totalAmount;
  const StatisticItem({
    required this.type,
    required this.totalAmount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("${totalAmount.toStringAsFixed(2)}\$", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
        SizedBox(height: 15),
        Icon(type.icon)
      ],
    );
  }
}
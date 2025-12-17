import 'package:flutter/material.dart';
import '../model/expense_model.dart';
import './statisticItem.dart';

class StatisticCard extends StatelessWidget {
  final List<Expense> expenses;
  const StatisticCard({
    required this.expenses,
    super.key,
  });

  Map<ExpenseType, double> getTotalByType(List<Expense> expenses) {
    Map<ExpenseType, double> totals = {};
    for (var expense in expenses) {
      totals[expense.type] = (totals[expense.type] ?? 0) + expense.amount;
    }
    return totals;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      ),
      margin: EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ...ExpenseType.values.map((t)=>
              StatisticItem(type: t, totalAmount:  getTotalByType(expenses)[t] ?? 0)
            )
          ],
        ),
      ),
    );
  }
}
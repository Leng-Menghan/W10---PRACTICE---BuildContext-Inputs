import '../model/expense_model.dart';

List<Expense> expenses = [
  Expense(
    title: "Burger & Fries",
    amount: 7.50,
    date: DateTime(2025, 1, 5),
    type: ExpenseType.food,
  ),
  Expense(
    title: "Coffee",
    amount: 2.80,
    date: DateTime(2025, 1, 6),
    type: ExpenseType.food,
  ),
  Expense(
    title: "Bus Ticket",
    amount: 1.25,
    date: DateTime(2025, 1, 6),
    type: ExpenseType.travel,
  )
];



import 'package:flutter/material.dart';
import '../model/expense_model.dart';

class ExpenseForm extends StatefulWidget {
  final Function(Expense) onPressCreate;
  const ExpenseForm({required this.onPressCreate, super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  ExpenseType selectedCategory = ExpenseType.food;
  DateTime? selectedDate;

  String get getDate => selectedDate == null ? "No date selected" : "${selectedDate!.toLocal()}".split(' ')[0];

  void onCreate() async {
    final String title = titleController.text;
    final double? amount = double.tryParse(amountController.text);

    bool validTitle = title.isNotEmpty;
    bool validAmount = amount != null && amount > 0;
    bool validDate = selectedDate != null;
    bool isValid = validTitle && validAmount && validDate;

    if (!isValid) {
      String errorMessage = "";
      if (!validTitle) {
        errorMessage =  "The title cannot be empty";
      }
      else if(!validAmount) {
         errorMessage =  "The amount shall be a positive number";
      }else if(!validDate){
        errorMessage = "The date must be selected";
      }
      await showWarningDialog("Invalid input", errorMessage);
      return;
    }

    Expense expense = Expense(title: title, amount: amount, date: selectedDate!, type: selectedCategory);
    widget.onPressCreate(expense);
    Navigator.pop(context);
  }

  Future<void> showWarningDialog(String title, String message) async {
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx), 
            child: Text("Okay")),
        ],
      ),
    );
  }

  void onCloseModal() {
    Navigator.pop(context);
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2015, 8),
      lastDate: DateTime(2101)
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          TextField(
            maxLength: 50,
            decoration: InputDecoration(labelText: "Title"),
            controller: titleController,
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 150,
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: amountController,
                  decoration: InputDecoration(labelText: "Amount", prefixText: "\$", ),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(getDate, style: TextStyle(fontSize: 16),),
                  IconButton(onPressed: () => selectDate(), icon: Icon(Icons.calendar_month, size: 30,))
                ],
              )
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DropdownButton(
                value: selectedCategory,
                items: ExpenseType.values.map((t)=>
                  DropdownMenuItem(value: t, child: Text(t.name.toUpperCase()))
                ).toList(), 
                onChanged: (expenseType) {
                  setState(() {
                    selectedCategory = expenseType!;
                  });
                }
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: onCloseModal,
                    child: Text("Cancel"),
                  ),
                  SizedBox(width: 20),
                  FilledButton.tonal(
                    onPressed: onCreate,
                    child: Text("Save Expense"),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
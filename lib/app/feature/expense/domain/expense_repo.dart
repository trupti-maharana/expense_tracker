import 'package:expense_tracker/app/feature/expense/data/model/expense_model.dart';
import 'package:hive/hive.dart';

class ExpenseRepository {
  final Box<Expense> expenseBox;

  ExpenseRepository({required this.expenseBox});
  Future<List<Expense>> getExpenses() async {
    return expenseBox.values.toList();
  }

  Future<void> addExpense(Expense expense) async {
    await expenseBox.add(expense);
  }

  // Future<void> deleteExpense(String id) async {
  //   expenseBox.values.toList().removeWhere((e) => e.id == id);
  // }

  Future<void> deleteExpense(String id) async {
    final expenseEntry = expenseBox.toMap().entries.firstWhere(
      (entry) => entry.value.id == id,
    );

    await expenseBox.delete(expenseEntry.key);
  }

  Future<void> updateExpense(Expense expense) async {
    final expenseEntry = expenseBox.toMap().entries.firstWhere(
      (entry) => entry.value.id == expense.id,
    );
    final expenseKey = expenseEntry.key;
    await expenseBox.put(expenseKey, expense);
  }
}

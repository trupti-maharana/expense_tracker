import 'package:expense_tracker/app/feature/expense/data/model/expense_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(ExpenseAdapter());

    await Hive.openBox<Expense>('expenses');
  }

  static Box<Expense> get expenseBox {
    return Hive.box<Expense>('expenses');
  }
}

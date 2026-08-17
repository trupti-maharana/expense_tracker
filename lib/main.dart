import 'package:expense_tracker/app/feature/expense/domain/expense_repo.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_bloc.dart';
import 'package:expense_tracker/app/feature/expense/presentation/pages/expense_dashboardpage.dart';
import 'package:expense_tracker/core/hive/hive_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();

  runApp(
    BlocProvider(
      create: (_) => ExpenseBloc(
        expenseRepository: ExpenseRepository(
          expenseBox: HiveService.expenseBox,
        ),
      ),
      child: const ExpenseTrackerApp(),
    ),
  );
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const ExpenseDashboardPage(),
    );
  }
}

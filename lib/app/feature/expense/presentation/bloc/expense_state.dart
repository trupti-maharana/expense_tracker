import 'package:equatable/equatable.dart';
import 'package:expense_tracker/app/feature/expense/data/model/expense_model.dart';

enum ExpenseStatus { loading, loaded, error, added }

class ExpenseState extends Equatable {
  final ExpenseStatus status;
  final List<Expense> expenses;
  final String? errorMessage;
  final double totalAmount;
  final int totalExpenseCount;
  final Map<String, double> categoryTotals;

  const ExpenseState({
    this.status = ExpenseStatus.loading,
    this.expenses = const [],
    this.errorMessage,
    this.totalAmount = 0.0,
    this.totalExpenseCount = 0,
    this.categoryTotals = const {},
  });

  ExpenseState copyWith({
    ExpenseStatus? status,
    List<Expense>? expenses,
    String? errorMessage,
    List<Expense>? filteredExpenses,
    double? totalAmount,
    int? totalExpenseCount,
    Map<String, double>? categoryTotals,
  }) {
    return ExpenseState(
      status: status ?? this.status,
      expenses: expenses ?? this.expenses,
      errorMessage: errorMessage ?? this.errorMessage,
      totalAmount: totalAmount ?? this.totalAmount,
      totalExpenseCount: totalExpenseCount ?? this.totalExpenseCount,
      categoryTotals: categoryTotals ?? this.categoryTotals,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
    status,
    expenses,
    errorMessage,
    totalAmount,
    totalExpenseCount,
    categoryTotals,
  ];
}

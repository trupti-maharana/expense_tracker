import 'package:equatable/equatable.dart';
import 'package:expense_tracker/app/feature/expense/data/model/expense_model.dart';

enum ExpenseStatus { loading, loaded, error, added }

class ExpenseState extends Equatable {
  final ExpenseStatus status;
  final List<Expense> expenses;
  final String? errorMessage;
  final List<Expense> filteredExpenses;

  const ExpenseState({
    this.status = ExpenseStatus.loading,
    this.expenses = const [],
    this.errorMessage,
    this.filteredExpenses = const [],
  });

  ExpenseState copyWith({
    ExpenseStatus? status,
    List<Expense>? expenses,
    String? errorMessage,
    List<Expense>? filteredExpenses,
  }) {
    return ExpenseState(
      status: status ?? this.status,
      expenses: expenses ?? this.expenses,
      errorMessage: errorMessage ?? this.errorMessage,
      filteredExpenses: filteredExpenses ?? this.filteredExpenses,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [status, expenses, errorMessage, filteredExpenses];
}

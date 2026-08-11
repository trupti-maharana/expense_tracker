import 'package:expense_tracker/app/feature/expense/data/model/expense_model.dart';
import 'package:expense_tracker/app/feature/expense/domain/expense_repo.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_event.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_state.dart';
import 'package:expense_tracker/app/feature/expense/presentation/utils/expense_const.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final ExpenseRepository expenseRepository;
  ExpenseBloc({required this.expenseRepository}) : super(const ExpenseState()) {
    on<LoadExpense>(_onLoadExpenseList);
    on<AddExpense>(_onAddExpense);
    on<DeleteExpense>(_onDeleteExpense);
    on<UpdateExpense>(_onUpdateExpense);
    on<ApplyFilter>(_onApplyFilter);
    on<SearchExpense>(_onSearchExpense);
  }

  // Load expense from repo
  Future<void> _onLoadExpenseList(
    LoadExpense event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(status: ExpenseStatus.loading));
    try {
      final result = await expenseRepository.getExpenses();
      emit(state.copyWith(status: ExpenseStatus.loaded, expenses: result));
    } catch (e) {
      emit(
        state.copyWith(status: ExpenseStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onAddExpense(
    AddExpense event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(status: ExpenseStatus.loading));
    try {
      await expenseRepository.addExpense(event.expense);
      final expenses = await expenseRepository.getExpenses();
      emit(state.copyWith(status: ExpenseStatus.loaded, expenses: expenses));
    } catch (e) {
      emit(
        state.copyWith(status: ExpenseStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onDeleteExpense(
    DeleteExpense event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(status: ExpenseStatus.loading));
    try {
      await expenseRepository.deleteExpense(event.id);
      final expense = await expenseRepository.getExpenses();
      emit(state.copyWith(status: ExpenseStatus.loaded, expenses: expense));
    } catch (e) {
      emit(
        state.copyWith(status: ExpenseStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onUpdateExpense(
    UpdateExpense event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(status: ExpenseStatus.loading));
    try {
      await expenseRepository.updateExpense(event.expense);
      final expense = await expenseRepository.getExpenses();
      emit(state.copyWith(status: ExpenseStatus.loaded, expenses: expense));
    } catch (e) {
      emit(
        state.copyWith(status: ExpenseStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onApplyFilter(
    ApplyFilter event,
    Emitter<ExpenseState> emit,
  ) async {
    try {
      final expenses = await expenseRepository.getExpenses();
      List<Expense> result = [...expenses];

      if (event.category != "All") {
        result = result.where((e) => e.category == event.category).toList();
      }
      switch (event.sortType) {
        case SortType.newest:
          result.sort((a, b) => b.date.compareTo(a.date));
          break;
        case SortType.oldest:
          result.sort((a, b) => a.date.compareTo(b.date));
          break;

        case SortType.amountHighToLow:
          result.sort((a, b) => b.amount.compareTo(a.amount));
          break;

        case SortType.amountLowToHigh:
          result.sort((a, b) => a.amount.compareTo(b.amount));
          break;
      }
      emit(state.copyWith(expenses: result));
    } catch (e) {
      emit(
        state.copyWith(status: ExpenseStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onSearchExpense(
    SearchExpense event,
    Emitter<ExpenseState> emit,
  ) async {
    try {
      final expenses = await expenseRepository.getExpenses();
      final result = expenses
          .where(
            (value) => value.title.toLowerCase().contains(
              event.searchKeyword.toLowerCase(),
            ),
          )
          .toList();
      emit(state.copyWith(expenses: result));
    } catch (e) {
      emit(
        state.copyWith(status: ExpenseStatus.error, errorMessage: e.toString()),
      );
    }
  }
}

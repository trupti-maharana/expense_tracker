import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:expense_tracker/app/feature/expense/data/model/expense_model.dart';
import 'package:expense_tracker/app/feature/expense/presentation/utils/expense_const.dart';

abstract class ExpenseEvent extends Equatable {
  const ExpenseEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadExpense extends ExpenseEvent {
  const LoadExpense();
}

class AddExpense extends ExpenseEvent {
  final Expense expense;
  const AddExpense({required this.expense});
  @override
  List<Object?> get props => [expense];
}

class DeleteExpense extends ExpenseEvent {
  final String id;
  const DeleteExpense({required this.id});
  @override
  List<Object> get props => [id];
}

class UpdateExpense extends ExpenseEvent {
  final Expense expense;
  const UpdateExpense({required this.expense});

  @override
  List<Object> get props => [expense];
}

class ApplyFilter extends ExpenseEvent {
  final String category;
  final SortType sortType;
  const ApplyFilter({required this.category, required this.sortType});

  @override
  List<Object> get props => [category, sortType];
}

class SearchExpense extends ExpenseEvent {
  final String searchKeyword;
  const SearchExpense({required this.searchKeyword});

  @override
  List<Object> get props => [searchKeyword];
}

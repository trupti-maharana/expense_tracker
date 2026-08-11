import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_bloc.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_event.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_state.dart';
import 'package:expense_tracker/app/feature/expense/presentation/pages/add_expense_page.dart';
import 'package:expense_tracker/app/feature/expense/presentation/widgets/filter_screen.dart';
import 'package:expense_tracker/app/feature/expense/presentation/widgets/searchwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ExpenseViewPage extends StatefulWidget {
  const ExpenseViewPage({super.key});

  @override
  State<ExpenseViewPage> createState() => _ExpenseViewPageState();
}

class _ExpenseViewPageState extends State<ExpenseViewPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ExpenseBloc>().add(LoadExpense());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Expense Tracker"),
            IconButton(
              onPressed: () {
                BlocProvider.value(
                  value: BlocProvider.of<ExpenseBloc>(context),
                );
                showFilterBottomSheet(context);
              },
              icon: Icon(Icons.filter_alt_outlined),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (context, state) {
          if (state.status == ExpenseStatus.loading) {
            return Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              ExpenseSearchField(),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.expenses.length,
                  itemBuilder: (context, index) {
                    final expense = state.expenses[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      child: ListTile(
                        leading: CircleAvatar(child: Text(expense.category[0])),
                        title: Text(expense.title),
                        subtitle: Text(
                          "${expense.category} • ${DateFormat('dd MMM yyyy').format(expense.date)}",
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "₹${expense.amount.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 4),
                            IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                // You will dispatch DeleteExpense here
                                _showDeleteDialog(context, expense.id);
                              },
                            ),
                            const SizedBox(width: 4),
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.grey),
                              onPressed: () {
                                // You will dispatch DeleteExpense here
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: BlocProvider.of<ExpenseBloc>(
                                        context,
                                      ),
                                      child: ExpenseFormPage(expense: expense),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          // BlocProvider.value(value: BlocProvider.of<ExpenseBloc>(context),ch))
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: BlocProvider.of<ExpenseBloc>(context),
                child: const ExpenseFormPage(),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _showDeleteDialog(BuildContext context, String id) async {
    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Delete Expense'),
          content: const Text('Are you sure you want to delete this expense?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                // You will dispatch DeleteExpense here
                context.read<ExpenseBloc>().add(DeleteExpense(id: id));
                Navigator.pop(context);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}

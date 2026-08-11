import 'package:expense_tracker/app/feature/expense/data/model/expense_model.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_bloc.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_event.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class ExpenseFormPage extends StatefulWidget {
  final Expense? expense;

  const ExpenseFormPage({super.key, this.expense});

  @override
  State<ExpenseFormPage> createState() => _ExpenseFormPageState();
}

class _ExpenseFormPageState extends State<ExpenseFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  final List<String> _categories = [
    'Food',
    'Offline Groceries',
    "Online Food",
    'Travel',
    'Shopping',
    'Bills',
    'Health',
    'Entertainment',
    'Other',
  ];

  String? _selectedCategory;
  DateTime _selectedDate = DateTime.now();

  bool get isEditing => widget.expense != null;
  static const uuid = Uuid();

  @override
  void initState() {
    super.initState();

    if (isEditing) {
      _titleController.text = widget.expense!.title;
      _amountController.text = widget.expense!.amount.toString();
      _selectedCategory = widget.expense!.category;
      _selectedDate = widget.expense!.date;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Edit Expense" : "Add Expense"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: BlocListener<ExpenseBloc, ExpenseState>(
          listener: (context, state) {
            // TODO: implement listener
            if (state.status == ExpenseStatus.loading) {
              Center(child: CircularProgressIndicator());
            }
            if (state.status == ExpenseStatus.loaded) {
              Navigator.pop(context);
            }
            if (state.status == ExpenseStatus.error) {
              final snackBar = SnackBar(
                content: const Text('Expense updated successfully'),
                duration: const Duration(
                  seconds: 3,
                ), // Controls visibility time
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          },
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: "Expense Title",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.description),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter expense title";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: "Amount",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.currency_rupee),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter amount";
                    }

                    final amount = double.tryParse(value);

                    if (amount == null || amount <= 0) {
                      return "Enter a valid amount";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory,
                  decoration: const InputDecoration(
                    labelText: "Category",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.category),
                  ),
                  items: _categories
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return "Please select category";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: _pickDate,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: "Date",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.calendar_month),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(DateFormat('dd MMM yyyy').format(_selectedDate)),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: FilledButton.icon(
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      if (isEditing) {
                        context.read<ExpenseBloc>().add(
                          UpdateExpense(
                            expense: Expense(
                              id: widget.expense?.id ?? "",
                              title: _titleController.text,
                              amount: double.parse(_amountController.text),
                              category: _selectedCategory!,
                              date: _selectedDate,
                            ),
                          ),
                        );
                      } else {
                        context.read<ExpenseBloc>().add(
                          AddExpense(
                            expense: Expense(
                              id: uuid.v4(),
                              title: _titleController.text,
                              amount: double.parse(_amountController.text),
                              category: _selectedCategory!,
                              date: _selectedDate,
                            ),
                          ),
                        );
                      }
                    },
                    icon: Icon(isEditing ? Icons.edit : Icons.save),
                    label: Text(
                      isEditing ? "Update Expense" : "Save Expense",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

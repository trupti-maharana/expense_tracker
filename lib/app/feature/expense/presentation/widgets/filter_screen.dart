import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_bloc.dart';
import 'package:expense_tracker/app/feature/expense/presentation/bloc/expense_event.dart';
import 'package:expense_tracker/app/feature/expense/presentation/utils/expense_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> showFilterBottomSheet(BuildContext context) async {
  String? selectedCategory;
  SortType selectedSort = SortType.newest;

  final categories = [
    'All',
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

  final sortOptions = [
    {'title': 'Newest First', 'type': SortType.newest},
    {'title': 'Oldest First', 'type': SortType.oldest},
    {'title': 'Amount: High to Low', 'type': SortType.amountHighToLow},
    {'title': 'Amount: Low to High', 'type': SortType.amountLowToHigh},
  ];
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (c) {
      return StatefulBuilder(
        builder: (ct, setState) {
          return Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Filter Expenses',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Category',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 8),

                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  hint: const Text('Select Category'),
                  items: categories
                      .map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  'Sort By',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 8),

                DropdownButtonFormField<SortType>(
                  initialValue: selectedSort,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  items: sortOptions
                      .map(
                        (e) => DropdownMenuItem<SortType>(
                          value: e['type'] as SortType,
                          child: Text(e['title'] as String),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedSort = value!;
                    });
                  },
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('Cancel'),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          // Dispatch Filter Event here later
                          context.read<ExpenseBloc>().add(
                            ApplyFilter(
                              category: selectedCategory ?? "All",
                              sortType: selectedSort,
                            ),
                          );
                          Navigator.pop(context);
                        },
                        child: const Text('Apply'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

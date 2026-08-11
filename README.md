# Expense Tracker

A simple Flutter expense tracker app built to learn and practice **BLoC state management** from start to finish.

The project focuses on understanding how UI, Events, BLoC, Repository, and Local Storage work together in a real Flutter application.

## 🚀 Features

- Add expenses
- View all expenses
- Update expenses
- Delete expenses
- Filter expenses by category
- Sort expenses
  - Newest
  - Oldest
  - Amount: High to Low
  - Amount: Low to High
- Search expenses by title
- Local data persistence using Hive
- Loading and error state handling

## 🛠️ Tech Stack

- Flutter 3.44.8
- Dart
- BLoC
- Equatable
- Hive
- Hive Flutter
- Build Runner

## 🏗️ Architecture

The application follows a simple layered architecture:

```text
UI
 ↓
BLoC
 ↓
Repository
 ↓
Hive
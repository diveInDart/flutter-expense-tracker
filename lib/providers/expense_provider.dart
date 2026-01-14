import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/expense.dart';
import 'package:flutter_application_1/services/expense_services.dart';

class ExpenseProvider extends ChangeNotifier {
  final ExpenseService _expenseService = ExpenseService();

  List<Expense> _expenses = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Expense> get expenses => _expenses;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void loadExpenses() {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _expenses = _expenseService.fetchExpenses();
    } catch (e) {
      _errorMessage = "Failed to load expenses";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void addExpense(Expense expense) {
    try {
      _expenseService.addExpense(expense);
      _expenses.add(expense);
      notifyListeners();
    } catch (e) {
      _errorMessage = "Failed to add expense";
      notifyListeners();
    }
  }

  void deleteExpense(String id) {
    try {
      _expenseService.deleteExpense(id);
      _expenses.removeWhere((e) => e.id == id);
      notifyListeners();
    } catch (e) {
      _errorMessage = "Failed to delete expense";
      notifyListeners();
    }
  }

  void simulateRealTimeUpdate() {
    Future.delayed(const Duration(seconds: 5), () {
      addExpense(
        Expense(
          id: DateTime.now().toString(),
          title: "Real-time Expense",
          amount: 200,
          category: "Auto",
          date: DateTime.now(),
        ),
      );
    });
  }
}

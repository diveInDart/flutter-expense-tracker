import '../models/expense.dart';

class ExpenseService {
  final List<Expense> _dummyExpenses = [
    Expense(
      id: '1',
      title: 'Groceries',
      amount: 500,
      category: 'Food',
      date: DateTime.now(),
    ),
    Expense(
      id: '2',
      title: 'Bus Ticket',
      amount: 50,
      category: 'Travel',
      date: DateTime.now(),
    ),
  ];

  List<Expense> fetchExpenses() {
    // In future: API or database call
    return _dummyExpenses;
  }

  void addExpense(Expense expense) {
    _dummyExpenses.add(expense);
  }

  void deleteExpense(String id) {
    _dummyExpenses.removeWhere((e) => e.id == id);
  }
}

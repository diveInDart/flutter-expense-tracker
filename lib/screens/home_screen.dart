import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/expense.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../widgets/expense_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Load data once when screen opens
    Future.microtask(() {
      final provider = context.read<ExpenseProvider>();
      provider.loadExpenses();
      provider.simulateRealTimeUpdate();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expense Tracker")),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.expenses.isEmpty) {
            return const Center(child: Text("No expenses added"));
          }

          if (provider.errorMessage != null) {
            return Center(child: Text(provider.errorMessage!));
          }

          return ListView.builder(
            itemCount: provider.expenses.length,
            itemBuilder: (context, index) {
              final expense = provider.expenses[index];
              return ExpenseTile(expense: expense);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addDummyExpense,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addDummyExpense() {
    context.read<ExpenseProvider>().addExpense(
      Expense(
        id: DateTime.now().toString(),
        title: "Coffee",
        amount: 100,
        category: "Food",
        date: DateTime.now(),
      ),
    );
  }
}

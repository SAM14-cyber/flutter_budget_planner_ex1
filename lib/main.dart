import 'package:flutter/material.dart';

void main() {
  runApp(const MediaBudgetPlannerApp());
}

class MediaBudgetPlannerApp extends StatelessWidget {
  const MediaBudgetPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Budget Planner - Assets and Media',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const MediaBudgetPlannerHome(),
    );
  }
}

class MediaBudgetPlannerHome extends StatelessWidget {
  const MediaBudgetPlannerHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Planner - Assets & Media'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Monthly Expense Summary',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: const [
                  ExpenseCard(
                    category: 'Food',
                    amount: '₹8,000',
                    imagePath: 'assets/images/food.png',
                  ),
                  ExpenseCard(
                    category: 'Rent',
                    amount: '₹12,000',
                    imagePath: 'assets/images/rent.png',
                  ),
                  ExpenseCard(
                    category: 'Travel',
                    amount: '₹4,000',
                    imagePath: 'assets/images/travel.png',
                  ),
                  ExpenseCard(
                    category: 'Entertainment',
                    amount: '₹5,000',
                    imagePath: 'assets/images/entertainment.png',
                  ),
                  ExpenseCard(
                    category: 'Shopping',
                    amount: '₹6,000',
                    imagePath: 'assets/images/shopping.png',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            const Card(
              color: Colors.teal,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Total Savings: ₹15,000',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  final String category;
  final String amount;
  final String imagePath;

  const ExpenseCard({
    super.key,
    required this.category,
    required this.amount,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.asset(
            imagePath,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: const Text('Monthly Expense'),
        trailing: Text(
          amount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
      ),
    );
  }
}

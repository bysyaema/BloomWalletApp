import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';
import '../widgets/grid_menu_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Coffee Shop', '-Rp30.000', 'Food'),
      TransactionModel('Grab Ride', '-Rp55.000', 'Travel'),
      TransactionModel('Gym Membership', '-Rp170.000', 'Health'),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Entertainment'),
      TransactionModel('Clothing Store', '-Rp250.000', 'Shopping'),
      TransactionModel('Electric Bill', '-Rp200.000', 'Utilities'),
      TransactionModel('Freelance Payment', '+Rp1.500.000', 'Income'),
      TransactionModel('Savings Deposit', '+Rp500.000', 'Savings'),
      TransactionModel('Grocery Store', '-Rp120.000', 'Food'),
      TransactionModel('Bus Fare', '-Rp10.000', 'Transport'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bloom Wallet',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_outlined, color: Colors.black54),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Cards',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ===== Card Section =====
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  AtmCard(
                    bankName: 'Bloom Bank',
                    cardNumber: '**** 2345',
                    balance: 'Rp12.500.000',
                    color1: Color(0xFFD7E3FC), // baby blue
                    color2: Color(0xFFFDE2E4), // peach
                  ),
                  AtmCard(
                    bankName: 'Sunrise Bank',
                    cardNumber: '**** 8765',
                    balance: 'Rp5.350.000',
                    color1: Color(0xFFE8DFF5), // lavender
                    color2: Color(0xFFD1E9F6), // light blue
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ===== Grid Menu =====
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                GridMenuItem(icon: Icons.fastfood, label: 'Food'),
                GridMenuItem(icon: Icons.travel_explore, label: 'Travel'),
                GridMenuItem(icon: Icons.favorite, label: 'Health'),
                GridMenuItem(icon: Icons.event, label: 'Event'),
                GridMenuItem(icon: Icons.shopping_bag, label: 'Shopping'),
                GridMenuItem(icon: Icons.savings, label: 'Savings'),
                GridMenuItem(icon: Icons.receipt_long, label: 'Bills'),
                GridMenuItem(icon: Icons.directions_bus, label: 'Transport'),
              ],
            ),

            const SizedBox(height: 24),

            // ===== Transaction List =====
            const Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return TransactionItem(transaction: transactions[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/transaction_model.dart';
import '../widgets/atm_card_network.dart';
import '../widgets/grid_menu_network.dart';
import '../widgets/transaction_item_network.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Coffee Shop', 35000, 'Food', true),
      TransactionModel('Grab Ride', 25000, 'Travel', true),
      TransactionModel('Gym Membership', 150000, 'Health', true),
      TransactionModel('Movie Ticket', 60000, 'Event', true),
      TransactionModel('Salary', 5000000, 'Income', false),
    ];

    final menus = [
      {
        'icon':
            'https://cdn-icons-png.flaticon.com/512/1046/1046784.png',
        'label': 'Food',
        'color': Colors.pinkAccent,
      },
      {
        'icon':
            'https://cdn-icons-png.flaticon.com/512/3097/3097412.png',
        'label': 'Travel',
        'color': Colors.blueAccent,
      },
      {
        'icon':
            'https://cdn-icons-png.flaticon.com/512/2927/2927347.png',
        'label': 'Event',
        'color': Colors.amberAccent,
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Finance Mate',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),

              const Text('My Cards',
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),

              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    AtmCardNetwork(
                      bankName: 'Bank A',
                      cardNumber: '**** 2345',
                      balance: 'Rp12.500.000',
                      color1: Color(0xFF5F0A87),
                      color2: Color(0xFFA4508B),
                    ),
                    AtmCardNetwork(
                      bankName: 'Bank B',
                      cardNumber: '**** 8765',
                      balance: 'Rp5.350.000',
                      color1: Color(0xFF00C6FF),
                      color2: Color(0xFF0072FF),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                physics: const NeverScrollableScrollPhysics(),
                children: menus
                    .map((m) => GridMenuNetwork(
                          iconUrl: m['icon'] as String,
                          label: m['label'] as String,
                          color: m['color'] as Color,
                        ))
                    .toList(),
              ),

              const SizedBox(height: 24),

              const Text('Recent Transactions',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  return TransactionItemNetwork(
                      transaction: transactions[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class TransactionItemNetwork extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItemNetwork({super.key, required this.transaction});

  IconData _getIcon(String category) {
    switch (category) {
      case 'Food':
        return Icons.fastfood_rounded;
      case 'Travel':
        return Icons.airplanemode_active_rounded;
      case 'Health':
        return Icons.favorite_rounded;
      case 'Event':
        return Icons.event_rounded;
      case 'Income':
        return Icons.attach_money_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1A3D),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: Colors.deepPurpleAccent.withOpacity(0.15),
          child: Icon(_getIcon(transaction.category),
              color: Colors.deepPurpleAccent, size: 20),
        ),
        title: Text(transaction.title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w600)),
        subtitle: Text(transaction.category,
            style: const TextStyle(color: Colors.white54, fontSize: 13)),
        trailing: Text(
          '${transaction.isExpense ? '-' : '+'}Rp${_formatRp(transaction.amount)}',
          style: TextStyle(
            color: transaction.isExpense ? Colors.redAccent : Colors.greenAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  String _formatRp(double value) {
    final str = value.toStringAsFixed(0);
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final pos = str.length - i;
      buffer.write(str[i]);
      if (pos > 1 && pos % 3 == 1) buffer.write('.');
    }
    return buffer.toString();
  }
}

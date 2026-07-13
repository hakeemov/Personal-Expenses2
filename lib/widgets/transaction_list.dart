import 'package:flutter/material.dart';
import '../models/transaction.dart';
import 'package:intl/intl.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;
  final Function(int) deleteTransaction;

  const TransactionList(
    this.transactions,
    this.deleteTransaction, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 5,
          margin: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          child: ListTile(
          leading: CircleAvatar(
  radius: 35,
  backgroundColor: Colors.green,
  child: Padding(
    padding: const EdgeInsets.all(6),
    child: FittedBox(
      child: Text(
        '\$${transactions[index].amount.toStringAsFixed(2)}',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ),
),
            title: Text(
              transactions[index].title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
  DateFormat.yMMMd().format(transactions[index].date),
),
trailing: IconButton(
  onPressed: () {
    deleteTransaction(index);
  },
  icon: const Icon(
    Icons.delete,
    color: Colors.red,
  ),
),
          ),
        );
      },
    );
  }
}
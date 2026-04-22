import 'package:flutter/material.dart';
import 'package:nero/features/transactions/domain/transactions_with_category.dart';

class TransactionItem extends StatelessWidget {
  final TransactionsWithCategory data;
  const TransactionItem({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Icon(IconData(data.category?.iconCodePoint ?? 0, fontFamily: 'MaterialIcons')),
      ),
      title: Text(data.transaction.title ?? ''),
      subtitle: Text(data.transaction.date.toString()),
      trailing: Text(data.transaction.amountInCents.toString()),
      onTap: (){},
    );
  }
}
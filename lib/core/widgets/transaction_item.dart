import 'package:flutter/material.dart';
import 'package:nero/core/utils/app_theme.dart';
import 'package:nero/core/utils/formatters.dart';
import 'package:nero/features/transactions/domain/transactions_with_category.dart';

class TransactionItem extends StatelessWidget {
  final TransactionsWithCategory data;
  const TransactionItem({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.border, // #F5F5F5
          shape: BoxShape.circle,
        ),
        child: Icon(
          IconData(
            data.category?.iconCodePoint ?? 0,
            fontFamily: 'MaterialIcons',
          ),
          color: AppColors.tertiary, // #616161
        ),
      ),
      title: Text(data.transaction.title ?? '', style: AppTextStyles.txTitle),
      subtitle: Text(
        formatDate(data.transaction.date!),
        style: AppTextStyles.txDate,
      ),
      trailing: Text(
        formatAmount(data.transaction.amountInCents!, data.transaction.flow!),
        style: AppTextStyles.txAmount,
      ),
    );
  }
}

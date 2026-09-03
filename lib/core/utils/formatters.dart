import 'package:nero/core/models/transaction.dart';

String formatDate(DateTime date) {
  const months = [
    'Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun',
    'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}

String formatAmount(int amountInCents, Flow flow) {
  final value = (amountInCents / 100).toStringAsFixed(2).replaceAll('.', ',');
  final sign = flow == Flow.entry ? '+ R\$' : '− R\$';
  return '$sign $value';
}
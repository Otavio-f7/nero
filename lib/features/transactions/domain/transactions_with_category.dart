import 'package:nero/core/models/category.dart';
import 'package:nero/core/models/transaction.dart';

class TransactionsWithCategory {
  final Transaction transaction;
  final Category? category;
  
  TransactionsWithCategory({required this.transaction, this.category});
}
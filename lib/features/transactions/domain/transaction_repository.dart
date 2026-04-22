import 'package:nero/core/models/transaction.dart';
abstract class TransactionRepository {
  Future<List<Transaction>> getAllTransactions();
  Future<Transaction?> getTransactionById(int id);
  Future<int> saveTransaction(Transaction transaction);
  Future<bool> deleteTransaction(int id);
}


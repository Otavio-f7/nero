import 'package:isar_community/isar.dart';
import 'package:nero/core/models/transaction.dart';
import 'package:nero/core/services/isar_service.dart';
import 'package:nero/core/utils/exceptions.dart';
import 'package:nero/features/transactions/domain/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository{
  final IsarService _isarService;
  TransactionRepositoryImpl(this._isarService);
  
  @override
  Future<List<Transaction>> getAllTransactions() {
    try{
      return _isarService.readAll<Transaction>();
    } on IsarError catch (_){
      throw RepositoryException("Ops, ocorreu um erro na leitura dos dados!");
    } catch (e){
      throw RepositoryException("Ops, ocorreu um erro inesperado!");
    }
  }
  
  @override
  Future<Transaction?> getTransactionById(int id) {
    try{
      return _isarService.readById<Transaction>(id);
    }  on IsarError catch (_){
      throw RepositoryException("Ops, ocorreu um erro na leitura dos dados!");
    } catch (e){
      throw RepositoryException("Ops, ocorreu um erro inesperado!");
    }
  }
  
  @override
  Future<int> saveTransaction(Transaction transaction) {
    try{
      return _isarService.save<Transaction>(transaction);
    } on IsarError catch (_){
      throw RepositoryException("Ops, ocorreu um erro na escrita dos dados!");
    } catch (e){
      throw RepositoryException("Ops, ocorreu um erro inesperado!");
    }
  }

  @override
  Future<bool> deleteTransaction(int id) {
    try{
      return _isarService.delete<Transaction>(id);
    } on IsarError catch (_){
      throw RepositoryException("Ops, ocorreu um erro na escrita dos dados!");
    } catch (e){
      throw RepositoryException("Ops, ocorreu um erro inesperado!");
    }
  }
  
}
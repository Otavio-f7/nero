
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:mobx/mobx.dart';
import 'package:nero/features/transactions/domain/category_repository.dart';
import 'package:nero/features/transactions/domain/transaction_repository.dart';
import 'package:nero/features/transactions/domain/transactions_with_category.dart';

part 'transaction_store.g.dart';

class TransactionStore = TransactionStoreBase with _$TransactionStore;

abstract class TransactionStoreBase with Store{
  final TransactionRepository _transactionRepository;
  final CategoryRepository _categoryRepository;

  TransactionStoreBase(this._transactionRepository, this._categoryRepository);

  @observable
  ObservableList<TransactionsWithCategory> transactions = ObservableList();

  @observable
  ObservableList<TransactionsWithCategory> filteredTransactions = ObservableList();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @action
  Future<void> fetchAllTransactions() async {
    try {
      isLoading = true;
      final transactionsList = await _transactionRepository.getAllTransactions();
      final categories = await _categoryRepository.getAllCategory();
      
      transactions = ObservableList.of(transactionsList.map((t) => TransactionsWithCategory(
        transaction: t,
        category: categories.firstWhereOrNull((categorie) => categorie.id == t.categoryId),),
      ));
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }

  Future<void> addTransaction(TransactionsWithCategory transaction) async {
    try{
      isLoading = true;
      await _transactionRepository.saveTransaction(transaction.transaction);
      transactions.add(transaction);
    }catch(e){
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }

  Future<void> filterTransactions(bool showAll, List<String>? categories, Map<DateTime, DateTime>? dateRange) async {
    filteredTransactions = transactions;
    if(showAll){
      return;
    }
    if(categories != null ){
      for(var filtercategory in categories!){
        filteredTransactions = ObservableList.of(transactions.where((t)=> t.category?.name == filtercategory).toList());
      }
    }

    if(dateRange != null){
      filteredTransactions = ObservableList.of(filteredTransactions.where((t)=> t.transaction.date!.isAfter(dateRange.keys.first) && t.transaction.date!.isBefore(dateRange.values.first)).toList());
    }


  }
}

import 'package:collection/collection.dart';
import 'package:mobx/mobx.dart';
import 'package:nero/features/transactions/domain/category_repository.dart';
import 'package:nero/features/transactions/domain/transaction_repository.dart';
import 'package:nero/features/transactions/domain/transactions_with_category.dart';

part 'transaction_store.g.dart';

class TransactionStore = TransactionStoreBase with _$TransactionStoreBase;

abstract class TransactionStoreBase {
  final TransactionRepository _transactionRepository;
  final CategoryRepository _categoryRepository;

  TransactionStoreBase(this._transactionRepository, this._categoryRepository);

  @observable
  ObservableList<TransactionsWithCategory> transactions = ObservableList();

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
    final transactionsList = await _transactionRepository.getAllTransactions();
    final categories = await _categoryRepository.getAllCategory();
}
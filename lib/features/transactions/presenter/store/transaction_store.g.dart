// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TransactionStore on TransactionStoreBase, Store {
  late final _$transactionsAtom = Atom(
    name: 'TransactionStoreBase.transactions',
    context: context,
  );

  @override
  ObservableList<TransactionsWithCategory> get transactions {
    _$transactionsAtom.reportRead();
    return super.transactions;
  }

  @override
  set transactions(ObservableList<TransactionsWithCategory> value) {
    _$transactionsAtom.reportWrite(value, super.transactions, () {
      super.transactions = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: 'TransactionStoreBase.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: 'TransactionStoreBase.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$fetchAllTransactionsAsyncAction = AsyncAction(
    'TransactionStoreBase.fetchAllTransactions',
    context: context,
  );

  @override
  Future<void> fetchAllTransactions() {
    return _$fetchAllTransactionsAsyncAction.run(
      () => super.fetchAllTransactions(),
    );
  }

  @override
  String toString() {
    return '''
transactions: ${transactions},
isLoading: ${isLoading},
errorMessage: ${errorMessage}
    ''';
  }
}

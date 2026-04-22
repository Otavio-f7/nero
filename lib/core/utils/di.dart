import 'package:get_it/get_it.dart';
import 'package:nero/features/transactions/data/category_repository_impl.dart';
import 'package:nero/features/transactions/data/transaction_repository_impl.dart';
import 'package:nero/features/transactions/domain/category_repository.dart';
import 'package:nero/features/transactions/domain/transaction_repository.dart';
import 'package:nero/core/services/isar_service.dart';
import 'package:nero/features/transactions/presenter/store/transaction_store.dart';

class Di {
  final getIt = GetIt.instance;

  void configureDependencies() {
    getIt.registerLazySingleton<IsarService>(()=> IsarService());
    getIt.registerLazySingleton<CategoryRepository>(()=> CategoryRepositoryImpl(getIt()));
    getIt.registerLazySingleton<TransactionRepository>( ()=> TransactionRepositoryImpl(getIt()));
    getIt.registerFactory<TransactionStore>(()=> TransactionStore(getIt<TransactionRepository>(), getIt<CategoryRepository>()));
  }
}
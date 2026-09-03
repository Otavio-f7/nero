import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:nero/core/models/transaction.dart';
import 'package:nero/core/models/category.dart';

class IsarService {
  Future<void> init() async {
    final dir = await getApplicationCacheDirectory();
    await Isar.open(
      [TransactionSchema, CategorySchema],
      directory: dir.path,
      inspector: true,
    );
  }

  Future<Isar> getInstance() async {
    final isar = Isar.getInstance();
    if (isar == null) throw StateError('Db Not found');
    return isar;
  }

  Future<List<T>> readAll<T>() async {
    final isar = await getInstance();
    return await isar.collection<T>().where().findAll();
  }

  Future<T?> readById<T>(int id) async {
    final isar = await getInstance();
    return await isar.collection<T>().get(id);
  }

  Future<int> save<T>(T object) async {
    final isar = await getInstance();
    return await isar.collection<T>().put(object);
  }

  Future<bool> delete<T>(int id) async {
    final isar = await getInstance();
    return await isar.collection<T>().delete(id);
  }
}

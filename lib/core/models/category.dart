import 'package:isar_community/isar.dart';

part 'transactions.g.dart';

@collection
class Category {
  Id id = Isar.autoIncrement;

  String? name;

  int? iconCodePoint;
}

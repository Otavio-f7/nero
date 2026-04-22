import 'package:isar_community/isar.dart';
import 'package:nero/core/models/category.dart';

part 'transaction.g.dart';

@collection
class Transaction {
  Id id = Isar.autoIncrement;
  
  String? title;

  int? amountInCents;

  int? categoryId;

  DateTime? date;

  @enumerated
  Flow? flow;

}

enum Flow {
  entry,
  exit,
}
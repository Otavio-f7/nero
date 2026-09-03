import 'package:isar_community/isar.dart';

part 'transaction.g.dart';

@collection
class Transaction {
  Id id = Isar.autoIncrement;
  
  String? title;

  int? amountInCents;

  int? categoryId;

  DateTime? date;

  @enumerated
  Flow flow = Flow.exit;

}

enum Flow {
  entry,
  exit,
}
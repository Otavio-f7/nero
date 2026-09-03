import 'package:flutter/material.dart' hide Flow;
import 'package:get_it/get_it.dart';
import 'package:nero/core/models/category.dart';
import 'package:nero/core/models/transaction.dart';
import 'package:nero/core/services/isar_service.dart';
import 'package:nero/core/utils/app_theme.dart';
import 'package:nero/core/utils/di.dart';
import 'package:nero/features/transactions/domain/transactions_with_category.dart';
import 'package:nero/core/widgets/transaction_item.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Di().configureDependencies();
  await GetIt.instance<IsarService>().init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Olha o app Ae',
      theme: CustomThemeData.light,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void _incrementCounter() {
    setState(() {});
  }

  final List<TransactionsWithCategory> mock = [
    TransactionsWithCategory(
      transaction: Transaction()
        ..title = 'Aluguel'
        ..amountInCents = 150000
        ..date = DateTime(2026, 4, 15)
        ..flow = Flow.exit,
      category: Category()
        ..name = 'Moradia'
        ..iconCodePoint = Icons.home.codePoint,
    ),
    TransactionsWithCategory(
      transaction: Transaction()
        ..title = 'Salário'
        ..amountInCents = 450000
        ..date = DateTime(2026, 4, 1)
        ..flow = Flow.entry,
      category: Category()
        ..name = 'Renda'
        ..iconCodePoint = Icons.attach_money.codePoint,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.separated(
        itemCount: mock.length,
        separatorBuilder: (_, __) => Divider(
          color: AppColors.tertiary.withValues(alpha: 0.1),
          height: 1,
        ),
        itemBuilder: (_, index) => TransactionItem(data: mock[index]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

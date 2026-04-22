import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:nero/core/models/category.dart';
import 'package:nero/core/models/transaction.dart';
import 'package:nero/core/services/isar_service.dart';
import 'package:nero/core/utils/di.dart';
import 'package:nero/features/transactions/domain/transactions_with_category.dart';
import 'package:nero/features/transactions/presenter/widgets/transaction_item.dart';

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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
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
    setState(() {
      transactions.add(TransactionsWithCategory(
        transaction: Transaction(), category: Category()
        ));
    });
  }

  List<TransactionsWithCategory> transactions = [];

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: ListView.builder(
          itemCount: ,
          itemBuilder: (context, index) {
            return TransactionItem(data: transactions[index]);
          },)
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

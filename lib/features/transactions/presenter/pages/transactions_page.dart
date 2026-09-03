import 'package:flutter/material.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transações'),
      ),
      body: ListView.separated(
        itemBuilder: (BuildContext context, int index) {  },
        separatorBuilder: (BuildContext context, int index) {  },, itemCount: null,)
    );
  }
}
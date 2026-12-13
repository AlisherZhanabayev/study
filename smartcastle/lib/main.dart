import 'package:flutter/material.dart';

void main() {
  var account = Account();
  print(account.balance);
  account.withdraw(500);
  print(account.balance);
  account.withdraw(500);
  // account.balance = 1000;
  print(account.balance);
  runApp(const MainApp());
}

class Account {
  double _balance = 1000;

  double get balance => _balance;

  void withdraw(double sum) {
    // balance = balance - sum;
    if (sum <= _balance) _balance -= sum;
  }

  void deposit(double sum) {
    if (sum > 0) _balance += sum;
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}

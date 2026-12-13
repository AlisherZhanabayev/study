import 'package:flutter/material.dart';

void main() {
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
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'SmartCastle',
            style: TextStyle(color: Colors.white),
          ),
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          backgroundColor: Color.fromARGB(255, 26, 71, 150),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 16),
            Icon(Icons.more_vert, color: Colors.white),
            SizedBox(width: 16),
          ],
          centerTitle: true,
          // elevation: 4.0,
        ),
        body: Center(
          child: (Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/Flutter_logo.svg.webp',
                width: 300,
                height: 300,
                fit: BoxFit.cover,
              ),
              Text(
                'Hello SmartCastle!',
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: 'Roboto',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w300,
                  color: Colors.blueAccent,
                  decoration: TextDecoration.underline,
                ),
                textAlign: TextAlign.center,
              ),

              ElevatedButton(
                child: Text("Сохранить"),
                onPressed: () {
                  print("Elevated Button pressed");
                },
              ),
              TextButton(
                child: Text('Отменить'),
                onPressed: () {
                  print("Text Button pressed");
                },
              ),
            ],
          )),
        ),
        // body: Center(
        // child: Text(
        //   'Hello SmartCastle!',
        //   style: TextStyle(
        //     fontSize: 24,
        //     fontFamily: 'Roboto',
        //     fontStyle: FontStyle.italic,
        //     fontWeight: FontWeight.w300,
        //     color: Colors.blueAccent,
        //     decoration: TextDecoration.underline,
        //   ),
        //   textAlign: TextAlign.center,
        // ),
        // child: Icon(Icons.home, size: 250, color: Colors.blueAccent),
        // child: Image.asset(
        //   'assets/Flutter_logo.svg.webp',
        //   width: 200,
        //   height: 200,
        //   fit: BoxFit.cover,
        // ),
        // child: (ElevatedButton(
        //   child: Text("ElevatedButton"),
        //   // onPressed: () {
        //   //   print("Elevated Button pressed");
        //   // },
        //   onPressed: null,
        // )),
        // child: TextButton(
        //   child: Text('Отменить'),
        //   onPressed: () {
        //     print("Text Button pressed");
        //   },
        // child: IconButton(
        //   onPressed: () {
        //     print("Icon Button pressed");
        //   },
        //   icon: Icon(Icons.save),
        //   iconSize: 50,
        //   color: Color.fromARGB(255, 58, 97, 166),
        // ),
        // ),
      ),
    );
  }
}

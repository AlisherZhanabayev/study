import 'package:flutter/material.dart';

void main() {
  Car myCar = new Car(model: "Toyota");
  print(myCar.color);
  myCar.drive();

  var taxi = Car(model: "Hongqi");
  taxi.model = "Changang";
  taxi.year = 2025;
  taxi.color = 'Deep Purple';
  taxi.drive();

  var yourCar = Car(color: "Orange White", model: "Kia", year: 2026);
  yourCar.drive();

  runApp(const MainApp());
}

class Car {
  String color;
  String model;
  int year;

  Car({this.color = 'White', required this.model, this.year = 2014});

  void drive() {
    print("Поехали на $model ($color; $year года!)");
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

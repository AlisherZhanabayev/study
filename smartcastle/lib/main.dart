import 'package:flutter/material.dart';

void main() {
  // var student1 = Student(
  //   firstname: "Elom",
  //   grades: [90, 100, 90, 65],
  //   course: 4,
  // );
  // print(student1.average());
  // student1.printResult();

  // var student2 = Student(firstname: "Elom", grades: []);
  // print(student2.average());
  // student2.printResult();

  var superCar = SportCar(color: "White", model: "Tesla", year: 2026);
  superCar.drive();
  superCar.turboBoost();

  var teslaCar = Tesla();
  teslaCar.charge();
  teslaCar.drive();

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

class SportCar extends Car {
  SportCar({super.color = 'White', required super.model, super.year = 2014});

  void turboBoost() {
    print("Поехали на турбо ускорении");
  }
}

abstract class Electric {
  void charge();
}

class Tesla implements Electric {
  @override
  void charge() {
    print("Tesla is charging forward");
  }

  void drive() {
    print("Tesla is full self-driving!");
  }
}

class Student {
  String firstname;
  int course;
  List<int> grades;

  Student({required this.firstname, required this.grades, this.course = 0});

  double average() {
    int sum = 0;
    if (grades.isEmpty) return 0;
    for (var grade in grades) {
      sum += grade;
    }
    return sum / grades.length;
  }

  void printResult() {
    double average = this.average();

    print(
      "${this.firstname} ($course course) has average grade ${this.average()}",
    );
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

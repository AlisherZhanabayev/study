import 'package:flutter/material.dart';

const List<String> fruits = [
  'Apple',
  'Banana',
  'Cherry',
  'Date',
  'Elderberry',
  'Fig',
  'Grape',
  'Honeydew',
];

class GridPage extends StatelessWidget {
  const GridPage({super.key});

  @override
  Widget build(BuildContext context) {
    // return GridView.count(
    //   scrollDirection: Axis.vertical,
    //   crossAxisCount: 3,
    //   crossAxisSpacing: 10.0,
    //   mainAxisSpacing: 10.0,
    //   childAspectRatio: .75,
    //   padding: EdgeInsets.all(0.0),
    //   children: [
    //     Container(color: Colors.red),
    //     Container(color: Colors.green),
    //     Container(color: Colors.blue),
    //     Container(color: Colors.orange),
    //     Container(color: Colors.purple),
    //     Container(color: Colors.cyan),
    //     Container(color: Colors.pink),
    //     Container(color: Colors.yellow),
    //     Container(color: Colors.red),
    //     Container(color: Colors.green),
    //     Container(color: Colors.blue),
    //     Container(color: Colors.orange),
    //     Container(color: Colors.purple),
    //     Container(color: Colors.cyan),
    //     Container(color: Colors.pink),
    //     Container(color: Colors.yellow),
    //   ],
    // );
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
      ),
      itemCount: fruits.length,
      itemBuilder: (context, index) {
        return Card(
          color: Color.fromARGB(255, 26, 71, 150),
          child: Center(
            child: Text(fruits[index], style: TextStyle(color: Colors.white)),
          ),
        );
      },
    );
  }
}

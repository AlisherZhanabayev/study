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

const List<String> contacts = [
  'Jensen Huang',
  "Ilon Mask",
  "Warren Buffet",
  "Item 4",
  "Item 5",
  "Item 6",
  "Item 7",
  "Item 8",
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
        crossAxisCount: 2,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
        childAspectRatio: 1.5,
      ),
      // itemCount: fruits.length,
      // itemBuilder: (context, index) {
      //   return Card(
      //     color: Color.fromARGB(255, 26, 71, 150),
      //     child: Center(
      //       child: Text(fruits[index], style: TextStyle(color: Colors.white)),
      //     ),
      //   );
      // },
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: Color.fromARGB(255, 26, 71, 150),
                child: Text(
                  contacts[index][0],
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              SizedBox(height: 12),
              Text(
                contacts[index],
                style: TextStyle(color: Colors.grey[800], fontSize: 16),
              ),
            ],
          ),
        );
      },
    );
  }
}

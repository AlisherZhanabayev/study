import 'package:flutter/material.dart';

const List<String> items = [
  'Jensen Huang',
  "Ilon Mask",
  "Warren Buffet",
  "Item 4",
  "Item 5",
  "Item 6",
  "Item 7",
  "Item 8",
];

class ContactsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.separated(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index], style: TextStyle(fontSize: 24)),
            subtitle: Text("+7 999 999 99 99", style: TextStyle(fontSize: 16)),
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 26, 71, 150),
              child: Text(
                items[index][0],
                style: TextStyle(color: Colors.white),
              ),
            ),

            trailing: Icon(
              Icons.phone,
              color: Color.fromARGB(255, 26, 71, 150),
            ),
            onTap: () {
              print("Tapped on ${items[index]}");
            },
          );
        },
        separatorBuilder: (context, index) {
          return Divider();
        },
      ),
    );
  }
}

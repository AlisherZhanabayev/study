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

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MenuPage());
  }
}

class MenuPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    Center(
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
    ),
    Center(child: Text('Профиль', style: TextStyle(fontSize: 24))),
    Center(child: Text('Настройки', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartCastle', style: TextStyle(color: Colors.white)),
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        backgroundColor: Color.fromARGB(255, 26, 71, 150),
        actions: const [
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 16),
          Icon(Icons.more_vert, color: Colors.white),
          SizedBox(width: 16),
        ],
        centerTitle: true,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => {
          setState(() {
            _currentIndex = index;
          }),
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Профиль'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Настройки',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color.fromARGB(255, 26, 71, 150),
        child: Icon(Icons.phone, color: Colors.white),
      ),
    );
  }
}

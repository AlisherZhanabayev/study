import 'package:flutter/material.dart';

class Coffee {
  String name;
  String description;

  Coffee({required this.name, required this.description});
}

List<Coffee> items = [
  Coffee(
    name: 'Cappuccino',
    description: 'Эспрессо, горячее молоко и плотная молочная пенка',
  ),
  Coffee(
    name: 'Americano',
    description: 'Эспрессо, разбавленный горячей водой',
  ),
  Coffee(
    name: 'Flat white',
    description: 'Двойной эспрессо с мягким бархатным молоком',
  ),
  Coffee(
    name: 'Latte',
    description: 'Эспрессо с большим количеством молока и лёгкой пенкой',
  ),
  Coffee(name: 'Raf', description: 'Эспрессо со сливками и ванильным сахаром'),
  Coffee(name: 'Mocco', description: 'Латте с добавлением шоколада'),
  Coffee(
    name: 'Espresso',
    description: 'Крепкий концентрированный кофе, готовится под давлением',
  ),
];

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Coffee', style: TextStyle(color: Colors.white)),
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          backgroundColor: const Color.fromARGB(255, 8, 61, 62),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 16),
            Icon(Icons.more_vert, color: Colors.white),
            SizedBox(width: 16),
          ],
          centerTitle: true,
        ),
        body: Center(
          child: ListView.separated(
            itemBuilder: (context, index) {
              Coffee coffee = items[index];
              return ListTile(
                contentPadding: const EdgeInsets.only(left: 16, right: 4),
                title: Text(
                  coffee.name,
                  style: const TextStyle(fontSize: 20, color: Colors.black87),
                ),
                subtitle: Text(
                  coffee.description,
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
                leading: const CircleAvatar(
                  backgroundColor: Color.fromARGB(255, 245, 241, 232),
                  child: Icon(
                    Icons.coffee,
                    color: Color.fromARGB(255, 8, 61, 62),
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        print('${coffee.name} удалён из корзины');
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        print('${coffee.name} добавлен в корзину');
                      },
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const Divider();
            },
            itemCount: items.length,
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Color.fromARGB(255, 8, 61, 62),
          child: Icon(Icons.shopping_basket, color: Colors.white),
        ),
      ),
    );
  }
}

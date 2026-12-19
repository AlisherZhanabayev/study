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
    return MaterialApp(
      home: MenuPage() /* Scaffold(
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
          //   child: Column(
          //     // mainAxisAlignment: MainAxisAlignment.center,
          //     // crossAxisAlignment: CrossAxisAlignment.center,
          //     children: [
          //       Icon(Icons.star),
          //       SizedBox(height: 20),
          //       Text(
          //         "Stars",
          //         // style: TextStyle(fontSize: 24, backgroundColor: Colors.yellow),
          //       ),
          //       SizedBox(height: 20),
          //       Icon(Icons.stars),
          //       SizedBox(height: 20),
          //       SizedBox(
          //         height: 20,
          //         child: ElevatedButton(
          //           onPressed: () {},
          //           child: Text("SizedBox Button"),
          //         ),
          //       ),

          //       Padding(
          //         // padding: const EdgeInsets.all(16.0),
          //         // padding: const EdgeInsets.symmetric(horizontal: 35.0),
          //         padding: const EdgeInsets.only(
          //           top: 16.0,
          //           // bottom: 16.0,
          //           // left: 16.0,
          //           // right: 16.0,
          //         ),
          //         child: ElevatedButton(
          //           onPressed: () {},
          //           child: Text("Padding Button"),
          //         ),
          //       ),

          //       // Spacer(),
          //       Container(
          //         padding: const EdgeInsets.all(16.0),
          //         // color: Colors.blue,
          //         decoration: BoxDecoration(
          //           color: Colors.blue,
          //           borderRadius: BorderRadius.circular(8.0),
          //           border: Border.all(color: Colors.black, width: 3.0),
          //           boxShadow: [
          //             BoxShadow(
          //               color: Colors.grey.withValues(alpha: 0.5),
          //               spreadRadius: 2,
          //               blurRadius: 5,
          //               offset: Offset(0, 3),
          //             ),
          //           ],
          //         ),
          //         child: ElevatedButton(
          //           onPressed: () {},
          //           child: Text("Container Text"),
          //         ),
          //       ),

          //       // Spacer(),
          //       // Expanded(
          //       //   child: ElevatedButton(
          //       //     onPressed: () {},
          //       //     child: Text(
          //       //       "Epanded Button long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text",
          //       //     ),
          //       //   ),
          //       // ),
          //       Stack(
          //         children: [
          //           Image.asset(
          //             'assets/Flutter_logo.svg.webp',
          //             width: 300,
          //             height: 300,
          //             fit: BoxFit.cover,
          //           ),
          //           Positioned(
          //             top: 10,
          //             left: 10,
          //             child: Container(
          //               color: Colors.black.withValues(alpha: 0.75),
          //               padding: const EdgeInsets.all(8.0),
          //               child: Text(
          //                 "Discount -50%",
          //                 style: TextStyle(fontSize: 16, color: Colors.white),
          //               ),
          //             ),
          //           ),
          //           Positioned(
          //             top: 10,
          //             right: 10,
          //             child: Container(
          //               // color: Colors.black.withValues(alpha: 0.75),
          //               padding: const EdgeInsets.all(8.0),
          //               decoration: BoxDecoration(
          //                 color: Colors.black,
          //                 borderRadius: BorderRadius.circular(28.0),
          //               ),
          //               child: const Icon(
          //                 Icons.favorite,
          //                 color: Colors.white,
          //                 size: 16,
          //               ),
          //             ),
          //           ),
          //         ],
          //       ),

          //       Image.asset(
          //         'assets/Flutter_logo.svg.webp',
          //         width: 300,
          //         height: 300,
          //         fit: BoxFit.cover,
          //       ),

          //       // Text(
          //       //   'Hello SmartCastle!',
          //       //   style: TextStyle(
          //       //     fontSize: 24,
          //       //     fontFamily: 'Roboto',
          //       //     fontStyle: FontStyle.italic,
          //       //     fontWeight: FontWeight.w300,
          //       //     color: Colors.blueAccent,
          //       //     decoration: TextDecoration.underline,
          //       //   ),
          //       //   textAlign: TextAlign.center,
          //       // ),

          //       // ElevatedButton(
          //       //   child: Text("Сохранить"),
          //       //   onPressed: () {
          //       //     print("Elevated Button pressed");
          //       //   },
          //       // ),
          //       // TextButton(
          //       //   child: Text('Отменить'),
          //       //   onPressed: () {
          //       //     print("Text Button pressed");
          //       //   },
          //       // ),
          //     ],
          //   ),
          // ),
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
          // child: ListView(
          //   children: [
          //     Container(
          //       padding: const EdgeInsets.all(16.0),
          //       height: 300,
          //       color: Colors.red,
          //     ),
          //     Container(
          //       padding: const EdgeInsets.all(16.0),
          //       height: 300,
          //       color: Colors.green,
          //     ),
          //     Container(
          //       padding: const EdgeInsets.all(16.0),
          //       height: 300,
          //       color: Colors.blue,
          //     ),
          //   ],
          // ),
          // child: ListView.builder(
          //   itemCount: items.length,
          //   itemBuilder: (context, index) {
          //     return Text(items[index], style: TextStyle(fontSize: 24));
          //   },
          child: ListView.separated(
            itemCount: items.length,
            itemBuilder: (context, index) {
              // return Text(items[index], style: TextStyle(fontSize: 24));
              return ListTile(
                title: Text(items[index], style: TextStyle(fontSize: 24)),
                subtitle: Text(
                  "+7 999 999 99 99",
                  style: TextStyle(fontSize: 16),
                ),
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
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color.fromARGB(255, 26, 71, 150),
          child: Icon(Icons.phone, color: Colors.white),
        ),
      ), */,
    );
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
    Center(child: Text('Главная', style: TextStyle(fontSize: 24))),
    Center(child: Text('Профиль', style: TextStyle(fontSize: 24))),
    Center(child: Text('Настройки', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu')),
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
    );
  }
}

import 'package:flutter/material.dart';

class FlutterPage extends StatelessWidget {
  const FlutterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 32.0),
      child: Center(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.star),
            SizedBox(height: 20),
            Text(
              "Stars",
              // style: TextStyle(fontSize: 24, backgroundColor: Colors.yellow),
            ),
            SizedBox(height: 20),
            Icon(Icons.stars),
            SizedBox(height: 20),
            SizedBox(
              height: 20,
              child: ElevatedButton(
                onPressed: () {},
                child: Text("SizedBox Button"),
              ),
            ),

            Padding(
              // padding: const EdgeInsets.all(16.0),
              // padding: const EdgeInsets.symmetric(horizontal: 35.0),
              padding: const EdgeInsets.only(
                top: 16.0,
                // bottom: 16.0,
                // left: 16.0,
                // right: 16.0,
              ),
              child: ElevatedButton(
                onPressed: () {},
                child: Text("Padding Button"),
              ),
            ),

            // Spacer(),
            Container(
              padding: const EdgeInsets.all(16.0),
              // color: Colors.blue,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(color: Colors.black, width: 3.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {},
                child: Text("Container Text"),
              ),
            ),

            // Spacer(),
            // Expanded(
            //   child: ElevatedButton(
            //     onPressed: () {},
            //     child: Text(
            //       "Epanded Button long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text",
            //     ),
            //   ),
            // ),
            Stack(
              children: [
                Image.asset(
                  'assets/Flutter_logo.svg.webp',
                  width: 300,
                  height: 300,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.75),
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Discount -50%",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    // color: Colors.black.withValues(alpha: 0.75),
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(28.0),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),

            Image.asset(
              'assets/Flutter_logo.svg.webp',
              width: 300,
              height: 300,
              fit: BoxFit.cover,
            ),

            // Text(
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

            // ElevatedButton(
            //   child: Text("Сохранить"),
            //   onPressed: () {
            //     print("Elevated Button pressed");
            //   },
            // ),
            // TextButton(
            //   child: Text('Отменить'),
            //   onPressed: () {
            //     print("Text Button pressed");
            //   },
            // ),
          ],
        ),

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
      ),
    );
  }
}

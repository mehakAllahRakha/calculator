import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String input = ""; // yahan numbers store honge

  Widget calcButton(
    String text, {
    Color color = Colors.grey,
    double w = 100,
    double h = 70,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          if (text == "Clear") {
            input = "";
          } else if (text == "=") {
            // abhi simple rakha, bas same input dikhayega
            // baad me logic lagayenge
          } else {
            input += text; // har button ka text add hoga
          }
        });
      },
      child: Container(
        height: h,
        width: w,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          toolbarHeight: 70,
          backgroundColor: Colors.blue,
          title: Text(
            "Calculator ()",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        body: Column(
          children: [
            // display screen
            Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.all(20),
              height: 120,
              color: Colors.black,
              child: Text(
                input,
                style: TextStyle(color: Colors.white, fontSize: 40),
              ),
            ),

            SizedBox(height: 20),

            // first row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calcButton("9"),
                SizedBox(width: 20),
                calcButton("8"),
                SizedBox(width: 20),
                calcButton("7"),
                SizedBox(width: 20),
                calcButton("+", color: Colors.red, w: 60, h: 60),
              ],
            ),
            SizedBox(height: 20),

            // second row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calcButton("6"),
                SizedBox(width: 20),
                calcButton("5"),
                SizedBox(width: 20),
                calcButton("4"),
                SizedBox(width: 20),
                calcButton("-", color: Colors.red, w: 60, h: 60),
              ],
            ),
            SizedBox(height: 20),

            // third row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calcButton("3"),
                SizedBox(width: 20),
                calcButton("2"),
                SizedBox(width: 20),
                calcButton("1"),
                SizedBox(width: 20),
                calcButton("x", color: Colors.red, w: 60, h: 60),
              ],
            ),
            SizedBox(height: 20),

            // fourth row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calcButton("0"),
                SizedBox(width: 20),
                calcButton("."),
                SizedBox(width: 20),
                calcButton("="),
                SizedBox(width: 20),
                calcButton("Clear", color: Colors.red, w: 80, h: 60),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

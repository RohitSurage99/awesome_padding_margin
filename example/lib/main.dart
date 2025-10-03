import 'package:awesome_padding_margin/awesome_extensions.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Widget Extensions Example')),
        body: ListView(
          children: [
            Text('Hello World').paddingAll(20).marginSymmetric(horizontal: 16).sliverBox,
            Container(color: Colors.red, height: 50).marginOnly(top: 20, left: 10),
          ],
        ),
      ),
    );
  }
}

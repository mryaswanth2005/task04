import 'package:flutter/material.dart';
import 'package:task04/home/homepage.dart';

void main(List<String> args) {
  runApp(MyMain());
}

class MyMain extends StatelessWidget {
  const MyMain({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: myhome());
  }
}

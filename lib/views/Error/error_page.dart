import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';

class ErrorPage extends StatefulWidget {
  const ErrorPage({super.key});

  @override
  State<ErrorPage> createState() => _ErrorPageState();
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pellipandiri App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ErrorPage(),
    );
  }
}

class _ErrorPageState extends State<ErrorPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: Column(
        children: [
          const Center(
            child: Image(
              image: AssetImage("assets/error.png"),
            ),
          ),
          Text(
            "Connection Failed",
            style: TextStyle(
              color: appThemeMerunColor,
            ),
          )
        ],
      ),
    );
  }
}

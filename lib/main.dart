import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/home_page.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env'); // load local .env (not committed)
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'What\'s News',
      home: HomePage(),
    );
  }
}
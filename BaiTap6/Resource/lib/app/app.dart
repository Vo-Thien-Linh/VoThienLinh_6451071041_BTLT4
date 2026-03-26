import 'package:flutter/material.dart';
import '../views/register.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Linh',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const RegisterView(),
    );
  }
}

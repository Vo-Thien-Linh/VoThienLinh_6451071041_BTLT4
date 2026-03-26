import 'package:flutter/material.dart';
import '../views/booking_view.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BookingView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
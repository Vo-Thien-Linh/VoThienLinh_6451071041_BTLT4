import 'package:flutter/material.dart';
import '../views/survey_view.dart';

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SurveyView(), debugShowCheckedModeBanner: false);
  }
}

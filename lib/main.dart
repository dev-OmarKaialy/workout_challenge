import 'package:flutter/material.dart';
import 'package:workout_challenge/select_goal_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primaryColor: Color(0xff5F825C), fontFamily: 'Poppins'),
      home: SelectGoalScreen(),
    );
  }
}

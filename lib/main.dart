import 'package:flutter/material.dart';
import 'package:quiz_app/views/start_view.dart';

void main() {
  runApp(const QuizApp());
}


class QuizApp extends StatelessWidget{
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: StartView(),
    );
  }

}
 
 
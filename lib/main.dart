import 'package:flutter/material.dart';
import 'package:marketta/onbording_screen.dart';
import 'package:marketta/splash.dart';

void main() => runApp(markettaapp());

class markettaapp extends StatelessWidget {
  const markettaapp({super.key});

  @override
  Widget build(BuildContext context) {
    //mn nawm danaya bradarakam la tanishtm wastayaaa
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash(),
    );
  }
}

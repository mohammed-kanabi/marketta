import 'package:flutter/material.dart';
import 'package:marketta/onbording/splash.dart';


void main() => runApp(markettaapp());

class markettaapp extends StatelessWidget {
  const markettaapp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash(),
    );
  }
}

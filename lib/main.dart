import 'package:flutter/material.dart';
import 'package:flutter_kurdish_localization/flutter_kurdish_localization.dart';
import 'package:marketta/onbording/splash.dart';

void main() => runApp(markettaapp());

class markettaapp extends StatelessWidget {
  const markettaapp({super.key});

  @override
  Widget build(BuildContext context) {
    //mn nawm danaya bradarakam la tanishtm wastayaaa
    return const MaterialApp(
      localizationsDelegates: const [
        KurdishMaterialLocalizations.delegate,
        KurdishWidgetLocalizations.delegate,
      ],
      locale: Locale('en'),
      supportedLocales: [Locale('ku'), Locale('en')],
      debugShowCheckedModeBanner: false,
      home: Splash(),
    );
  }
}

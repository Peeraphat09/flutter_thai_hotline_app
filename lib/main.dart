import 'package:flutter/material.dart';
import 'views/splash_screen_ui.dart';

import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const FlutterKinCakeKunApp());
}

// -----------------------------------------------
class FlutterKinCakeKunApp extends StatelessWidget {
  const FlutterKinCakeKunApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreenUI(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}

import 'dart:async'; // To use Timer for scheduling delayed tasks
import 'package:flutter/material.dart'; // Core Flutter package for building UI
import 'package:marketta/navigation%20_bar_style/Final_view.dart';
import 'package:marketta/onbording/onbording_screen.dart'; // Import for your onboarding screen
import 'package:shared_preferences/shared_preferences.dart'; // For saving and retrieving persistent data

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();

    // Set a timer to delay navigation for 2 seconds, simulating a splash screen display
    Timer(
      const Duration(seconds: 2),
      () async {
        // Check if the user is logged in using SharedPreferences
        bool Onboarding = await checkIfUserOnboarding();

        if (Onboarding) {
          // If the user is logged in, navigate to the home screen (IntroductionPageView)
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => FinalView()),
          );
        } else {
          // If the user is not logged in, navigate to the onboarding screen (or sign-in screen)
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    IntroductionPageView()), // Modify if needed
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold widget to define the basic layout structure of the app
    return Scaffold(
      backgroundColor: Colors.white, // Background color of the splash screen
      body: Center(
        // Center widget to center its child (logo) on the screen
        child: Container(
          height: 600, // Height of the container holding the image
          width: 350, // Width of the container holding the image
          decoration: const BoxDecoration(
            // Decoration property to define how the container should be styled
            image: DecorationImage(
              image: AssetImage(
                  'assets/logo/logo.png'), // Path to the splash screen image
              // fit: BoxFit.cover,  // Uncomment this line if you want the image to cover the entire container
            ),
          ),
        ),
      ),
    );
  }

  // Function to check if the user is logged in using SharedPreferences
  Future<bool> checkIfUserOnboarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Retrieve the login status, defaulting to false if not found
    return prefs.getBool('Onboarding') ?? false;
  }
}

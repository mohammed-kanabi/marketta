import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Profile_page/Profile_detail.dart';
import '../../navigation _bar_style/App_fader_effect_nav.dart'; 

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Determine the value of 'atBottom' based on your app's logic
    final bool atBottom = true;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.0), // Set the height of the AppBar
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xff4cc3cf), // Set the background color of the AppBar
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.0)), // Apply border radius to the bottom
          ),
          child: AppBar(
            backgroundColor: Colors.transparent, // Make AppBar background transparent to show container color
            elevation: 0, // Remove shadow from AppBar
            automaticallyImplyLeading: false, // Hide default leading widget (back button)
            toolbarHeight: 125, // Set the height of the toolbar
            title: Center(
              child: Text(
                'پرۆفایل', // Set the title text
                style: TextStyle(
                  color: Colors.white, // Set text color
                  fontSize: 20.0,
                  fontFamily: 'schyler' // Set text size
                ),
              ),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          ProfileDetail(), // Display the profile detail content
          // Add AppFaderEffect at the bottom of the screen
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AppFaderEffect(
              atBottom: atBottom, // Pass the 'atBottom' value to AppFaderEffect
            ),
          ),
        ],
      ),
    );
  }
}

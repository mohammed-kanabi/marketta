import 'package:flutter/material.dart';

import '../../navigation _bar_style/App_fader_effect_nav.dart';
import 'Categories_Body.dart';

class CategoriesPage extends StatefulWidget {
  
  @override

  _CategoriesPageState createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  bool _atBottom = true; // This flag is used to determine if the AppFaderEffect should be shown

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.0), // Adjust height of the AppBar
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.0), // Add horizontal padding to the AppBar
          decoration: BoxDecoration(
            color: Color(0XFF4CC3CF), // Set custom background color
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20.0)), // Apply border radius to the bottom of the AppBar
            boxShadow: [
              BoxShadow(
                color: Colors.black26, // Light shadow color
                blurRadius: 4.0, // Shadow blur radius
                offset: Offset(0, 2), // Shadow offset
              ),
            ],
          ),
          child: AppBar(
            toolbarHeight: 125, // Set custom toolbar height
            title: Center(
              child: Text(
                'بەشەکان',
                style: TextStyle(color: Colors.white, fontSize: 25,fontFamily: 'schyler'), // Style for the AppBar title
              ),
            ),
            centerTitle: true, // Center the AppBar title
            backgroundColor: Colors.transparent, // Make the AppBar background transparent
            elevation: 0, // Remove default AppBar elevation
          ),
        ),
      ),
      body: Stack(
        children: [
          VerticalCategory(), // Main content displaying categories
          
          // AppFaderEffect is positioned at the bottom of the screen
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AppFaderEffect(atBottom: _atBottom), // Fade effect widget
          ),
        ],
      ),
    );
  }
}

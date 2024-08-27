import 'package:flutter/material.dart';
import 'package:marketta/components_homescreen/appbbn.dart'; // Import the custom bottom navigation bar widget

class FinalView extends StatelessWidget {
  const FinalView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Your App Title'), // Set the title of the AppBar
        actions: [
          IconButton(
            icon: Icon(Icons.search), // Display a search icon on the right side of the AppBar
            onPressed: () {
              // Define what happens when the search icon is pressed
              // For now, it's empty, but you can add functionality here
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          _buildSection('Categories'),
          _buildSection('Popular'),
          _buildSection('Trending'),
          _buildSection('Sell'),
          _buildSection('Latest'),
        ],
      ),
      bottomNavigationBar: AppBBN(atBottom: false), // Use the custom AppBBN widget as the bottom navigation bar
      // `atBottom` parameter controls the placement or behavior of the AppBBN widget
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.0),
          // Replace with your actual content for each section
          Container(
            height: 150, // Adjust height as needed
            color: Colors.grey[300], // Placeholder color
            child: Center(child: Text('Content for $title')),
          ),
        ],
      ),
    );
  }
}

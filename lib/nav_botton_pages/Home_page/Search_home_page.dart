import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold for the Search Page with an AppBar and body content
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(180.0), // Increased height for a larger AppBar
        child: Container(
          decoration: BoxDecoration(
            color: Color(0XFF4CC3CF), // Background color for the AppBar
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(30.0), // Rounded corners at the bottom of the AppBar
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2), // Shadow color
                spreadRadius: 2, // Shadow spread
                blurRadius: 5, // Shadow blur
                offset: Offset(0, 3), // Shadow offset
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0), // Padding for top alignment
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0), // Left padding for the back button
                    child: Container(
                      width: 40.0, // Width of the circular background
                      height: 40.0, // Height of the circular background
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, // Circular shape for the button
                        color: Colors.white, // Background color for the button
                      ),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.black), // Back icon color
                        onPressed: () {
                          Navigator.pop(context); // Navigate back on press
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0), // Space between back button and title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Center(
                      child: Text(
                        'Search',
                        style: TextStyle(
                          color: Colors.white, // Title color
                          fontSize: 30.0, // Title font size
                          fontWeight: FontWeight.bold, // Title font weight
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0), // Space between title and search bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search...', // Placeholder text
                        hintStyle: TextStyle(
                          color: Colors.grey.shade600, // Placeholder text color
                          fontSize: 16.0, // Placeholder text font size
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0), // Rounded corners for the search bar
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.white, // Background color of the search bar
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12.0, // Vertical padding inside the search bar
                          horizontal: 20.0, // Horizontal padding inside the search bar
                        ),
                        prefixIcon: Icon(Icons.search, color: Colors.grey.shade600), // Search icon
                        suffixIcon: IconButton(
                          icon: Icon(Icons.filter_3_rounded, color: Colors.grey.shade600), // Filter icon
                          onPressed: () {
                            // Show bottom sheet with filter options
                            showModalBottomSheet(
                              context: context,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(25.0), // Rounded corners for bottom sheet
                                ),
                              ),
                              builder: (context) {
                                return Container(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                                        child: Text(
                                          'Search Filters',
                                          style: TextStyle(
                                            fontSize: 20.0, // Filter title font size
                                            fontWeight: FontWeight.bold, // Filter title font weight
                                            color: Colors.blue, // Filter title color
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      _buildDropdown(
                                        context,
                                        'Choose Category',
                                        ['Choose Category', 'Category 1', 'Category 2', 'Category 3'],
                                      ),
                                      SizedBox(height: 20),
                                      _buildDropdown(
                                        context,
                                        'Choose Subcategory',
                                        ['Choose Subcategory', 'Subcategory 1', 'Subcategory 2', 'Subcategory 3'],
                                      ),
                                      SizedBox(height: 20),
                                      _buildDropdown(
                                        context,
                                        'Choose Company',
                                        ['Choose Company', 'Company 1', 'Company 2', 'Company 3'],
                                      ),
                                      SizedBox(height: 20),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pop(context); // Close the bottom sheet
                                            },
                                            child: Text('Close'),
                                            style: ElevatedButton.styleFrom(
                                              foregroundColor: Colors.white, // Text color for the button
                                              backgroundColor: Colors.red, // Background color for the button
                                              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0), // Button padding
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10.0), // Button border radius
                                              ),
                                            ),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              // Apply filter logic here
                                            },
                                            child: Text('Apply'),
                                            style: ElevatedButton.styleFrom(
                                              foregroundColor: Colors.white, // Text color for the button
                                              backgroundColor: Colors.green, // Background color for the button
                                              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0), // Button padding
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10.0), // Button border radius
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Container(), // Body content of the page (currently empty)
    );
  }

  Widget _buildDropdown(BuildContext context, String defaultValue, List<String> options) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue, // Background color for the dropdown
        borderRadius: BorderRadius.circular(15.0), // Border radius for the dropdown
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // Shadow color
            spreadRadius: 2, // Shadow spread
            blurRadius: 5, // Shadow blur
            offset: Offset(0, 3), // Shadow offset
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0), // Rounded corners for the dropdown
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white, // Background color of the dropdown
          contentPadding: EdgeInsets.symmetric(
            vertical: 12.0, // Vertical padding inside the dropdown
            horizontal: 15.0, // Horizontal padding inside the dropdown
          ),
        ),
        value: defaultValue, // Default value displayed
        onChanged: (String? newValue) {
          // Handle selection changes here
        },
        items: options.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value), // Display item text
          );
        }).toList(),
      ),
    );
  }
}

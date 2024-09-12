import 'package:flutter/material.dart';

class VerticalCategory extends StatefulWidget {
  @override
  _VerticalCategoryState createState() => _VerticalCategoryState();
}

class _VerticalCategoryState extends State<VerticalCategory> {
  int selectedCategoryIndex = 0; // Tracks the currently selected category index
  String selectedCategory = 'Drinks'; // Default selected category

  final List<String> categories = [
    'Drinks',
    'Detergents',
    'Food',
    'Sweets',
    'Tissues',
    'Milk'
  ];

  final Map<String, String> categoryImages = {
    'Drinks': 'assets/images/drink1.jpg',
    'Detergents': 'assets/images/deter2.jpg',
    'Food': 'assets/images/food.jpg',
    'Sweets': 'assets/images/sweet1.jpg',
    'Tissues': 'assets/images/Tissues1.jpg',
    'Milk': 'assets/images/milk1.jpg',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Add padding to the entire layout
        child: Stack(
          children: [
            Row(
              children: [
                // Left ListView section with categories
                Container(
                  width: MediaQuery.of(context).size.width * 0.3, // Adjust the width of the ListView container
                  child: Padding(
                    padding: const EdgeInsets.all(8.0), // Add padding around the ListView
                    child: ListView.builder(
                      shrinkWrap: true, // Ensure ListView only takes up needed vertical space
                      itemCount: categories.length, // Number of categories
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0), // Add vertical padding between items
                          child: CategoryItem(
                            imagePath: 'assets/images/mahmud.jpg', // Placeholder image for each category
                            label: categories[index], // Category label
                            onTap: () {
                              setState(() {
                                selectedCategoryIndex = index; // Update selected category index
                                selectedCategory = categories[index]; // Update selected category
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
                // Right expanded area for displaying items in the selected category
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0), // Add padding around the content area
                    child: CategoryItemsView(category: selectedCategory), // Display items based on selected category
                  ),
                ),
              ],
            ),
            // Vertical line separating the ListView and content area
            Positioned(
              left: MediaQuery.of(context).size.width * 0.3, // Position the vertical line after the ListView
              top: kToolbarHeight, // Start the line below the AppBar
              bottom: 0, // Extend the line to the bottom of the screen
              child: Container(
                width: 2, // Width of the vertical line
                color: Colors.grey, // Color of the vertical line
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String imagePath; // Image path for the category
  final String label; // Label for the category
  final VoidCallback onTap; // Callback when the category is tapped
  final double size; // Size of the category item

  CategoryItem({
    required this.imagePath,
    required this.label,
    required this.onTap,
    this.size = 100.0, // Default size of the category item
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // Trigger the onTap callback when the item is tapped
      child: Column(
        children: [
          Image.asset(imagePath, width: size, height: size), // Display the category image
          SizedBox(height: 8), // Add space between the image and label
          Text(label, style: TextStyle(fontSize: 16)), // Display the category label
        ],
      ),
    );
  }
}
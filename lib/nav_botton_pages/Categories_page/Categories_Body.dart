import 'package:flutter/material.dart';

class VerticalCategory extends StatefulWidget {
  @override
  _VerticalCategoryState createState() => _VerticalCategoryState();
}

class _VerticalCategoryState extends State<VerticalCategory> {
  int selectedCategoryIndex = 0; // Tracks the currently selected category index
  String selectedCategory = 'Drinks'; // Default selected category

  // List of categories to display
  final List<String> categories = [
    'Drinks',
    'Detergents',
    'Food',
    'Sweets',
    'Tissues',
    'Milk'
  ];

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

// CategoryItem widget represents each category in the ListView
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

// CategoryItemsView displays a grid of items based on the selected category
class CategoryItemsView extends StatelessWidget {
  final String category; // The selected category

  CategoryItemsView({required this.category});

  @override
  Widget build(BuildContext context) {
    // Fetch items based on the selected category
    final items = getItemsForCategory(category);

    // Display items in a grid
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Number of columns in the grid
        crossAxisSpacing: 10.0, // Horizontal space between grid items
        mainAxisSpacing: 10.0, // Vertical space between grid items
      ),
      itemCount: items.length, // Number of items in the selected category
      itemBuilder: (context, index) {
        final item = items[index]; // Current item

        return Card(
          elevation: 5, // Elevation of the card for a shadow effect
          child: Column(
            children: [
              Image.asset(
                item['image'] ?? 'assets/default_image.png', // Use the item's image or a default image
                fit: BoxFit.cover, // Cover the available space
                height: 100, // Set the image height
                width: double.infinity, // Make the image fill the width of the card
              ),
              Padding(
                padding: const EdgeInsets.all(8.0), // Add padding around the item name
                child: Text(
                  item['name'] ?? 'No name', // Display the item name or a default text
                  style: TextStyle(fontWeight: FontWeight.bold), // Bold text for the item name
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Function to get items based on the selected category
  List<Map<String, String>> getItemsForCategory(String category) {
    // Example item data for each category
    if (category == 'Food') {
      return [
        {'name': 'Canned Food', 'image': 'assets/pizza.png'},
        {'name': 'Oil & Butters', 'image': 'assets/burger.png'},
        {'name': 'Noodles & Pasta', 'image': 'assets/pasta.png'},
        {'name': 'Sauces', 'image': 'assets/sandwich.png'},
        {'name': 'Legumes', 'image': 'assets/sandwich.png'},
        {'name': 'Grains', 'image': 'assets/sandwich.png'},
        {'name': 'Dairy', 'image': 'assets/sandwich.png'},
        {'name': 'Ready Food', 'image': 'assets/sandwich.png'},
      ];
    }
    if (category == 'Detergents') {
      return [
        {'name': 'Cleaners', 'image': 'assets/pizza.png'},
        {'name': 'Shampoos & Soaps', 'image': 'assets/burger.png'},
        {'name': 'Sterilizers', 'image': 'assets/pasta.png'},
      ];
    }
    if (category == 'Drinks') {
      return [
        {'name': 'Energy Drinks', 'image': 'assets/water.png'},
        {'name': 'Soft Drinks', 'image': 'assets/juice.png'},
        {'name': 'Coffee & Tea', 'image': 'assets/coffee.png'},
        {'name': 'Juices', 'image': 'assets/tea.png'},
      ];
    }
    if (category == 'Sweets') {
      return [
        {'name': 'Nestles', 'image': 'assets/chocolate.png'},
        {'name': 'Candies', 'image': 'assets/candy.png'},
      ];
    }
    if (category == 'Milk') {
      return [
        {'name': 'Baby Milk', 'image': 'assets/chips.png'},
      ];
    }
    if (category == 'Tissues') {
      return [
        {'name': 'Normal Tissues', 'image': 'assets/soda.png'},
        {'name': 'Toilet Tissues', 'image': 'assets/tea.png'},
      ];
    }
    
    // Default empty list or handle other cases
    return [];
  }
}

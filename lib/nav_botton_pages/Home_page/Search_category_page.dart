import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Home_page/Category_item.dart';

class SearchCategoryPage extends StatelessWidget {
  final String searchQuery;

  // Constructor to initialize searchQuery
  SearchCategoryPage({required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    // Fetch categories based on the search query
    final categories = getCategoriesForQuery(searchQuery);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120.0), // Height of the AppBar
        child: Container(
          decoration: BoxDecoration(
            color: Color(0XFF4CC3CF), // AppBar background color
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20.0), // Border radius at the bottom
            ),
          ),
          child: AppBar(
            backgroundColor: Colors.transparent, // Make AppBar background transparent
            elevation: 0, // Remove shadow
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white), // Back icon
              onPressed: () {
                Navigator.pop(context); // Navigate back to the previous screen
              },
            ),
            title: Center(
              child: Text(
                '$searchQuery Categories',
                style: TextStyle(
                  color: Colors.white, // Text color
                  fontSize: 20, // Text size
                ),
              ),
            ),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(75.0), // Height of the search bar
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white, // Background color of the TextField
                    hintText: 'Search...',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 16.0), // Hint text style
                    prefixIcon: Icon(Icons.search, color: Colors.black), // Search icon
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0), // Padding inside TextField
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0), // Border radius for default state
                      borderSide: BorderSide.none, // No border in default state
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.transparent), // Transparent border when not focused
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.transparent), // Transparent border when focused
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 100,), // Spacing between AppBar and GridView
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Number of columns in GridView
                crossAxisSpacing: 10.0, // Spacing between columns
                mainAxisSpacing: 10.0, // Spacing between rows
              ),
              itemCount: categories.length, // Number of items in GridView
              itemBuilder: (context, index) {
                final category = categories[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CategoryItemsPage(
                          categoryName: category['name'] ?? '', // Pass category name to CategoryItemsPage
                        ),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 5, // Elevation for shadow effect
                    child: Column(
                      children: [
                        Image.asset(
                          category['image'] ?? 'assets/default_image.png', // Default image if none provided
                          fit: BoxFit.cover, // Fit image to cover the container
                          height: 100, // Image height
                          width: double.infinity, // Image width
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            category['name'] ?? 'No name', // Display category name
                            style: TextStyle(fontWeight: FontWeight.bold), // Text style
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Sample categories based on search query with images
  List<Map<String, String>> getCategoriesForQuery(String query) {
    if (query == 'Food') {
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
    if (query == 'Detergents') {
      return [
        {'name': 'Cleaners', 'image': 'assets/pizza.png'},
        {'name': 'Shampoos & Soaps', 'image': 'assets/burger.png'},
        {'name': 'Sterilizers', 'image': 'assets/pasta.png'},
      ];
    }
    if (query == 'Drinks') {
      return [
        {'name': 'Energy Drinks', 'image': 'assets/water.png'},
        {'name': 'Soft Drinks', 'image': 'assets/juice.png'},
        {'name': 'Coffee & Tea', 'image': 'assets/coffee.png'},
        {'name': 'Juices', 'image': 'assets/tea.png'},
      ];
    }
    if (query == 'Sweets') {
      return [
        {'name': 'Nestles', 'image': 'assets/chocolate.png'},
        {'name': 'Candies', 'image': 'assets/candy.png'},
      ];
    }
    if (query == 'Milk') {
      return [
        {'name': 'Baby Milk', 'image': 'assets/chips.png'},
      ];
    }
    if (query == 'Tissues') {
      return [
        {'name': 'Normal Tissues', 'image': 'assets/soda.png'},
        {'name': 'Toilet Tissues', 'image': 'assets/tea.png'},
      ];
    }
    
    // Return an empty list if no matching query
    return [];
  }
}

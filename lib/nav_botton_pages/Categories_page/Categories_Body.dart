import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Categories_page/Category_item_view.dart';

class VerticalCategory extends StatefulWidget {
  @override
  _VerticalCategoryState createState() => _VerticalCategoryState();
}

class _VerticalCategoryState extends State<VerticalCategory> {
  int selectedCategoryIndex = 0;
  String selectedCategory = 'خواردنەوەکان'; // Default category

  final List<String> categories = [
    'خواردنەوەکان',
    'پاککەرەوەکان',
    'خواردن',
    'شیرینیەکان',
    'کلێنکسەکان',
    'شیر'
  ];

  final Map<String, String> categoryImages = {
    'خواردنەوەکان': 'assets/images/drink1.jpg',
    'پاککەرەوەکان': 'assets/images/cleaner.jpg',
    'خواردن': 'assets/images/food.jpg',
    'شیرینیەکان': 'assets/images/sweet1.jpg',
    'کلێنکسەکان': 'assets/images/Tissues1.jpg',
    'شیر': 'assets/images/milk1.jpg',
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
                // Left ListView section with additional padding
                Container(
                  width: MediaQuery.of(context).size.width *
                      0.3, // Adjust the width as needed
                  child: Padding(
                    padding: const EdgeInsets.all(
                        8.0), // Padding around the ListView
                    child: ListView.builder(
                      shrinkWrap:
                          true, // Allow the ListView to take up only as much vertical space as needed
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8.0), // Padding around each item
                          child: CategoryItem(
                            imagePath: categoryImages[categories[index]] ??
                                'assets/images/placeholder.jpg',
                            label: categories[index],
                            
                            onTap: () {
                              setState(() {
                                selectedCategoryIndex = index;
                                selectedCategory = categories[index];
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
                // Right expanded area for content with additional padding
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(
                        8.0), // Padding around the content area
                    child: CategoryItemsView(category: selectedCategory),
                  ),
                ),
              ],
            ),
            // Vertical line positioned between the ListView and the content
            Positioned(
              left: MediaQuery.of(context).size.width *
                  0.3, // Adjust position for the vertical line
              top: kToolbarHeight, // Start below the AppBar
              bottom: 0,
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
  final String imagePath;
  final String label;
  final VoidCallback onTap;
  final double size;
 

  CategoryItem({
    required this.imagePath,
    required this.label,
    required this.onTap,
    this.size = 100.0, // Adjust the size as needed
    
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Image.asset(imagePath, width: size, height: size, fit: BoxFit.cover),
          SizedBox(height: 8),
          Text(label, style: TextStyle(fontSize: 16,fontFamily: 'schyler')),
        ],
      ),
    );
  }
}

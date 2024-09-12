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
                '$searchQuery ',
                style: TextStyle(
                  color: Colors.white, // Text color
                  fontSize: 25,
                  fontFamily: 'schyler' // Text size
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
                    hintText: '...گەڕان',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 16.0,fontFamily: 'schyler'), // Hint text style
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
                            category['name'] ?? 'هیچ ناوێک نییە', // Display category name
                            style: TextStyle(fontWeight: FontWeight.bold,fontFamily: 'schyler',fontSize: 18), // Text style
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
    if (query == 'خواردن') {
      return [
        {'name': 'خواردنی لە قوتووکراو', 'image': 'assets/images/cannedfood.jpg'},
        {'name': 'ڕۆن و کەرە', 'image': 'assets/images/oil.jpg'},
        {'name': 'نۆدلس و مەعکەرۆنی', 'image': 'assets/images/nodles.jpg'},
        {'name': 'سۆسەکان', 'image':'assets/images/nodles.jpg'},
        {'name': 'پاقلەمەنی', 'image': 'assets/images/sauc.jpg'},
        {'name': 'دانەوێڵە', 'image': 'assets/images/nodles.jpg'},
        {'name': 'بەرهەمی شیری', 'image': 'assets/images/nodles.jpg'},
        {'name': 'خواردنی ئامادە', 'image': 'assets/images/nodles.jpg'},
      ];
    }
    if (query == 'پاککەرەوەکان') {
      return [
        {'name': 'پاککەرەوەکان', 'image': 'assets/images/cleaner.jpg'},
        {'name': 'شامپۆ و سابون', 'image': 'assets/images/shampo.jpg'},
        {'name': 'تەعقیمکەرەکان', 'image': 'assets/images/cleaner.jpg'},
      ];
    }
    if (query == 'خواردنەوەکان') {
      return [
        {'name': 'خواردنەوە وزەبەخشەکان', 'image': 'assets/images/energy.jpg'},
        {'name': 'خواردنەوە گازییەکان', 'image':  'assets/images/energy.jpg'},
        {'name': 'قاوە و چا', 'image':  'assets/images/energy.jpg'},
        {'name': 'شەربەتەکان', 'image':  'assets/images/energy.jpg'},
      ];
    }
    if (query == 'شیرینیەکان') {
      return [
        {'name': 'نەستەلەکان', 'image':  'assets/images/sweets.jpg'},
        {'name': 'شیرینی', 'image':'assets/images/sweets.jpg'},
      ];
    }
    if (query == 'شیر') {
      return [
        {'name': 'شیری منداڵ', 'image': 'assets/images/babymilk.jpg'},
      ];
    }
    if (query == 'کلێنکسەکان') {
      return [
        {'name': 'کلێنکسە ئاساییەکان', 'image': 'assets/images/normaltissues.jpg'},
        {'name': 'کلێنکسی توالێت', 'image': 'assets/images/normaltissues.jpg'},
      ];
    }
    
    // Return an empty list if no matching query
    return [];
  }
}

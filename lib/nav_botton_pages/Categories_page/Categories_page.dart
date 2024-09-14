import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:marketta/nav_botton_pages/Home_page/Category_item.dart';
import 'package:marketta/utils/consts.dart';

class CategoriesPage extends StatefulWidget {
  @override
  _CategoriesPageState createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  List categories = [];
  List categoryItems = [];
  String selectedCategoryId = '';

  @override
  void initState() {
    super.initState();
    fetchCategories();
  }

  // Fetch categories from the backend
  Future<void> fetchCategories() async {
    final response =
        await http.get(Uri.parse('${AppConsts.AppURL}get_categories.php'));
    if (response.statusCode == 200) {
      setState(() {
        categories = jsonDecode(response.body);
        if (categories.isNotEmpty) {
          selectedCategoryId = categories.first['id'].toString();
          fetchCategoryItems(selectedCategoryId);
        }
      });
    } else {
      // Handle error
      print('Failed to load categories');
    }
  }

  // Fetch category items based on selected category
  Future<void> fetchCategoryItems(String categoryId) async {
    final response = await http.get(Uri.parse(
        '${AppConsts.AppURL}get_category_items.php?category_id=$categoryId'));
    if (response.statusCode == 200) {
      setState(() {
        categoryItems = jsonDecode(response.body);
      });
    } else {
      // Handle error
      print('Failed to load category items');
    }
  }

  // Helper function to decode base64 image
  Uint8List decodeBase64Image(String base64String) {
    return base64Decode(base64String);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Categories',
          style: TextStyle(fontFamily: 'schyler'),
        ),
      ),
      body: Row(
        children: [
          // Left-side Category List
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.3,
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategoryId = category['id'].toString();
                      print("ded6rturyd");
                      fetchCategoryItems(selectedCategoryId);
                    });
                  },
                  child: Container(
                    color: selectedCategoryId == category['id'].toString()
                        ? Colors.grey[300]
                        : Colors.transparent,
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Image.memory(
                          decodeBase64Image(category['picture']),
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          category['title'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontFamily: 'schyler'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const VerticalDivider(width: 1.0),
          // Right-side Category Items Grid
          Expanded(
            child: categoryItems.isEmpty
                ? const Center(child: Text('No items available'))
                : GridView.builder(
                    padding: const EdgeInsets.all(8.0),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // Number of columns
                      crossAxisSpacing: 10.0,
                      mainAxisSpacing: 10.0,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: categoryItems.length,
                    itemBuilder: (context, index) {
                      final item = categoryItems[index];
                      return GestureDetector(
                        onTap: () {
                          // Navigate to detail page with item id and title
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CategoryItemsPage(
                                categoryId: item['id'].toString(),
                                categoryTitle: item['title'],
                              ),
                            ),
                          );
                        },
                        child: Card(
                          elevation: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Image.memory(
                                  decodeBase64Image(item['picture']),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  item['title'],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'schyler',
                                  ),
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
}

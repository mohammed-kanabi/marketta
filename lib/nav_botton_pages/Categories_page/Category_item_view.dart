import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Home_page/Category_item.dart';

class CategoryItemsView extends StatelessWidget {
  final String category;

  CategoryItemsView({required this.category});

  @override
  Widget build(BuildContext context) {
    final items = getItemsForCategory(category);

    return SafeArea(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 0.8, // Adjust this to control the image-text proportion
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CategoryItemsPage(
                    categoryName: item['name'] ?? 'ناوی نیە',
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0), // Add padding around the Card
              child: Card(
                elevation: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Image.asset(
                        item['image'] ?? 'assets/default_image.png', // Default image if none provided
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        item['name'] ?? 'ناوی نیە',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: 'schyler',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  List<Map<String, String>> getItemsForCategory(String category) {
    if (category == 'خواردن') {
      return [
        {'name': 'خواردنی لە قوتووکراو', 'image': 'assets/images/cannedfood.jpg'},
        {'name': 'ڕۆن و کەرە', 'image': 'assets/images/oil.jpg'},
        {'name': 'نۆدلس و مەعکەرۆنی', 'image': 'assets/images/nodles.jpg'},
        {'name': 'سۆسەکان', 'image': 'assets/images/nodles.jpg'},
        {'name': 'پاقلەمەنی', 'image': 'assets/images/sauc.jpg'},
        {'name': 'دانەوێڵە', 'image': 'assets/images/nodles.jpg'},
        {'name': 'بەرهەمی شیری', 'image': 'assets/images/nodles.jpg'},
        {'name': 'خواردنی ئامادە', 'image': 'assets/images/nodles.jpg'},
      ];
    }
    if (category == 'پاککەرەوەکان') {
      return [
        {'name': 'پاککەرەوەکان', 'image': 'assets/images/cleaner.jpg'},
        {'name': 'شامپۆ و سابون', 'image': 'assets/images/shampo.jpg'},
        {'name': 'تەعقیمکەرەکان', 'image': 'assets/images/cleaner.jpg'},
      ];
    }
    if (category == 'خواردنەوەکان') {
      return [
        {'name': 'خواردنەوە وزەبەخشەکان', 'image': 'assets/images/energy.jpg'},
        {'name': 'خواردنەوە گازییەکان', 'image': 'assets/images/energy.jpg'},
        {'name': 'قاوە و چا', 'image': 'assets/images/energy.jpg'},
        {'name': 'شەربەتەکان', 'image': 'assets/images/energy.jpg'},
      ];
    }
    if (category == 'شیرینیەکان') {
      return [
        {'name': 'نەستەلەکان', 'image': 'assets/images/sweets.jpg'},
        {'name': 'شیرینی', 'image': 'assets/images/sweets.jpg'},
      ];
    }
    if (category == 'شیر') {
      return [
        {'name': 'شیری منداڵ', 'image': 'assets/images/babymilk.jpg'},
      ];
    }
    if (category == 'کلێنکسەکان') {
      return [
        {'name': 'کلێنکسە ئاساییەکان', 'image': 'assets/images/normaltissues.jpg'},
        {'name': 'کلێنکسی توالێت', 'image': 'assets/images/normaltissues.jpg'},
      ];
    }

    // Default empty list or handle other cases
    return [];
  }
}

import 'dart:convert'; // To decode JSON
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:marketta/utils/consts.dart';
import 'product_detail_item.dart';

class CategoryItemsPage extends StatefulWidget {
  final String categoryId;
  final String categoryTitle;

  CategoryItemsPage({required this.categoryId, required this.categoryTitle});

  @override
  _CategoryItemsPageState createState() => _CategoryItemsPageState();
}

class _CategoryItemsPageState extends State<CategoryItemsPage> {
  List items = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchItems();
  }

  Future<void> fetchItems() async {
    final response = await http.get(
      Uri.parse(
          '${AppConsts.AppURL}fetch_items.php?category=${widget.categoryId}'),
    );

    if (response.statusCode == 200) {
      setState(() {
        items = json.decode(response.body);
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      throw Exception('Failed to load items');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryTitle),
        backgroundColor: const Color(0XFF4CC3CF),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator()) // Show loader while loading
          : items.isEmpty
              ? const Center(
                  child: Text('No items found')) // Show message if no items
              : ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return ListTile(
                      leading: item['picture'] != null
                          ? Image.memory(
                              base64Decode(item['picture']),
                              fit: BoxFit.cover,
                              width: 50,
                              height: 50,
                            )
                          : Image.asset(
                              'assets/default_image.png',
                              width: 50,
                              height: 50,
                            ),
                      title: Text(
                        item['title'] ?? 'No Name',
                        style: const TextStyle(fontFamily: 'schyler'),
                      ),
                      subtitle: Text(
                        'Price: \$${item['price'].toString()}', // Convert price to a string
                        style: const TextStyle(fontFamily: 'schyler'),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailItem(item: item),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}

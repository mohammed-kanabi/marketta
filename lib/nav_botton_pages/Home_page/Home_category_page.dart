import 'dart:async'; // Required for Timer
import 'dart:convert';
import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Home_page/Search_category_page.dart'; // Ensure this import path is correct
import 'package:http/http.dart' as http;
import 'package:marketta/utils/consts.dart';
import 'dart:typed_data';

class HomePagecategory extends StatefulWidget {
  @override
  _HomePagecategoryState createState() => _HomePagecategoryState();
}

class _HomePagecategoryState extends State<HomePagecategory> {
  int selectedCategoryIndex = 0; // Tracks the currently selected category
  int currentPageIndex = 0; // Tracks the current page in the PageView
  List<dynamic> images = []; // List to store the fetched images
  List<dynamic> categories = []; // List to store the fetched images
  List<dynamic> trendingItems = []; // Stores the trending products
  List<dynamic> latestItems = []; // Stores the latest products

  final PageController _pageController =
      PageController(); // Controller for PageView

  @override
  void initState() {
    super.initState();
    fetchImages(); // Fetch images on init
    fetchCategory();
    fetchItems();
  }

  Future<void> fetchImages() async {
    final response = await http.get(Uri.parse('${AppConsts.AppURL}ads.php'));

    if (response.statusCode == 200) {
      setState(() {
        images = json.decode(response.body);
      });
    } else {
      throw Exception('Failed to load images');
    }
  }

  Future<void> fetchCategory() async {
    final response =
        await http.get(Uri.parse('${AppConsts.AppURL}category.php'));

    if (response.statusCode == 200) {
      setState(() {
        categories = json.decode(response.body);
      });
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<void> fetchItems() async {
    final response =
        await http.get(Uri.parse('${AppConsts.AppURL}trend_new.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      // Debugging: Print the API response structure to inspect it
      print('API Response Data: $data');

      setState(() {
        trendingItems = data['trendingItems'];
        latestItems = data['latestItems'];
      });
    } else {
      throw Exception('Failed to load items');
    }
  }

  @override
  void dispose() {
    _pageController
        .dispose(); // Dispose of the PageController to prevent memory leaks
    super.dispose();
  }

  int currentIndex = 0; // Track the current index of the carousel

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Carousel with Dot Indicators
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  SizedBox(
                    height: 200,
                    child: images.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : CarouselSlider.builder(
                            options: CarouselOptions(
                              height: 200.0,
                              autoPlay: true,
                              autoPlayInterval: const Duration(seconds: 3),
                              enlargeCenterPage: true,
                              viewportFraction: 1.0,
                              onPageChanged: (index, reason) {
                                setState(() {
                                  currentIndex = index;
                                });
                              },
                            ),
                            itemCount: images.length,
                            itemBuilder:
                                (BuildContext context, int index, int realIdx) {
                              return Image.memory(
                                base64Decode(images[index]['picture'] ?? ''),
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                  ),
                  Positioned(
                    bottom: 10,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(images.length, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: currentIndex == index ? 12 : 8,
                          height: currentIndex == index ? 12 : 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentIndex == index
                                ? Colors.blueAccent
                                : Colors.grey,
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),

              // Categories Section
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'جۆرەکان', // Kurdish text for "Categories"
                  style: TextStyle(
                    fontFamily: 'schyler',
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: 180,
                child: categories.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: CategoryItem(
                              textStyle: const TextStyle(fontFamily: 'schyler'),
                              imagePath:
                                  base64Decode(categories[index]['picture']),
                              label: categories[index]['title'],
                              onTap: () {
                                setState(() {
                                  selectedCategoryIndex = index;
                                });
                                navigateToSearch(
                                    context,
                                    categories[index]['title'],
                                    categories[index]['id']
                                        .toString()); // Ensure id is a string
                              },
                            ),
                          );
                        },
                      ),
              ),

              // Trending Products Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text(
                  'بەرهەمە ترێندەکان',
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'schyler'),
                ),
              ),
              SizedBox(
                height: 180,
                child: trendingItems.isEmpty
                    ? const Center(
                        child:
                            CircularProgressIndicator()) // Show loader if no data
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: trendingItems.length,
                        itemBuilder: (context, index) {
                          return ProductItem(
                            imagePath:
                                base64Decode(trendingItems[index]['picture']),
                            label: trendingItems[index]['title'],
                            price:
                                '${trendingItems[index]['price'].toString()} IQD', // Convert price to string
                            onTap: () => navigateToProductDetail(
                                context,
                                trendingItems[index]['title'],
                                base64Decode(trendingItems[index]['picture']),
                                trendingItems[index]['price']
                                    .toString(), // Ensure price is a string
                                trendingItems[index]['description']),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 10),

              // Latest Products Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text(
                  'نوێترین بەرهەمەکان',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'schyler'),
                ),
              ),
              GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(), // Prevent scrolling in GridView
                itemCount: latestItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 3 / 4,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => navigateToProductDetail(
                        context,
                        latestItems[index]['title'],
                        base64Decode(latestItems[index]['picture']),
                        latestItems[index]['price']
                            .toString(), // Convert price to string
                        latestItems[index]['description']),
                    child: ProductItem(
                      imagePath: base64Decode(latestItems[index]['picture']),
                      label: latestItems[index]['title'],
                      price: '${latestItems[index]['price'].toString()} IQD',
                      onTap: () => navigateToProductDetail(
                          context,
                          latestItems[index]['title'],
                          base64Decode(latestItems[index]['picture']),
                          latestItems[index]['price'].toString(),
                          latestItems[index]['description']),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Method to navigate to the Search Page with the selected category
  void navigateToSearch(BuildContext context, String searchQuery, String id) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchCategoryPage(
          searchQuery: searchQuery,
          id: id,
        ),
      ),
    );
  }

  // Method to navigate to the Product Detail Page
  void navigateToProductDetail(BuildContext context, String productName,
      Uint8List picture, String price, String description) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage1(
          productName: productName,
          imagePath: picture,
          price: price,
          description: description,
        ),
      ),
    );
  }
}

// Widget for displaying a category item
class CategoryItem extends StatelessWidget {
  final Uint8List imagePath; // Fixed typo: Uint8List
  final String label;
  final VoidCallback onTap;
  final double size;
  final TextStyle textStyle;

  CategoryItem({
    required this.imagePath,
    required this.label,
    required this.onTap,
    this.size = 150.0, // Default size for category images
    this.textStyle = const TextStyle(), // TextStyle for label
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              image: DecorationImage(
                image: MemoryImage(imagePath), // Display base64 image
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(label, style: textStyle),
        ],
      ),
    );
  }
}

// Widget for displaying a product item
class ProductItem extends StatelessWidget {
  final Uint8List imagePath;
  final String label;
  final String price;
  final VoidCallback onTap;

  ProductItem({
    required this.imagePath,
    required this.label,
    required this.price,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              image: DecorationImage(
                image: MemoryImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
                fontFamily: 'schyler',
                fontWeight: FontWeight.bold,
                fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(price),
        ],
      ),
    );
  }
}

// Helper function to decode base64 image
Uint8List base64Decode(String base64String) {
  return base64.decode(base64String);
}

class ProductDetailPage1 extends StatelessWidget {
  final String productName;
  final Uint8List imagePath;
  final String price;
  final String description;

  const ProductDetailPage1({
    super.key,
    required this.productName,
    required this.imagePath,
    required this.price,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          productName,
          style: const TextStyle(fontFamily: 'schyler'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Center(
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(
                    image: MemoryImage(imagePath), // Display the image
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Product Name
            Text(
              productName,
              style: const TextStyle(
                fontFamily: 'schyler',
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 8),

            // Product Price
            Text(
              'Price: $price',
              style: const TextStyle(
                fontFamily: 'schyler',
                fontSize: 20,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 16),

            // Product Description
            const Text(
              'Description:',
              style: TextStyle(
                fontFamily: 'schyler',
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                fontFamily: 'schyler',
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 24),

            // Buy Button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Implement your buy functionality here
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Purchased $productName')),
                  );
                },
                child: const Text(
                  'Buy Now',
                  style: TextStyle(fontFamily: 'schyler', fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

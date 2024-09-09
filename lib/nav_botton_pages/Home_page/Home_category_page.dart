import 'dart:async';
import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Home_page/Search_category_page.dart';


class HomePagecategory extends StatefulWidget {
  @override
  _HomePagecategoryState createState() => _HomePagecategoryState();
}

class _HomePagecategoryState extends State<HomePagecategory> {
  int selectedCategoryIndex = 0; // To track the currently selected category
  int currentPageIndex = 0; // To track the current page in the PageView
  final PageController _pageController = PageController(); // Controller for PageView

  @override
  void initState() {
    super.initState();
    // Auto-slide the PageView images every 3 seconds
    Future.delayed(Duration.zero, () {
      Timer.periodic(Duration(seconds: 3), (Timer timer) {
        setState(() {
          if (currentPageIndex < 1) {
            currentPageIndex++;
          } else {
            currentPageIndex = 0;
          }
        });

        _pageController.animateToPage(
          currentPageIndex,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Carousel with Dot Indicators
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                SizedBox(
                  height: 200,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        currentPageIndex = index;
                      });
                    },
                    children: [
                      Image.asset('assets/images/mahmud.jpg', fit: BoxFit.cover),
                      Image.asset('assets/images/mahmud.jpg', fit: BoxFit.cover),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(2, (index) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
                      width: currentPageIndex == index ? 12.0 : 8.0,
                      height: currentPageIndex == index ? 12.0 : 8.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentPageIndex == index ? Colors.blue : Colors.grey,
                      ),
                    );
                  }),
                ),
              ],
            ),

            // Categories Section
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                'Categories',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: List.generate(6, (index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: CategoryItem(
                      imagePath: [
                        'assets/images/drinks.jpg',
                        'assets/images/detergents.jpg',
                        'assets/images/food.jpg',
                        'assets/images/sweets.jpg',
                        'assets/images/Tissues.jpg',
                        'assets/images/milk.jpg' // New Milk category image
                      ][index],
                      label: [
                        'Drinks',
                        'Detergents',
                        'Food',
                        'Sweets',
                        'Tissues',
                        'Milk' // New Milk category label
                      ][index],
                      onTap: () {
                        setState(() {
                          selectedCategoryIndex = index;
                        });
                        navigateToSearch(context, [
                          'Drinks',
                          'Detergents',
                          'Food',
                          'Sweets',
                          'Tissues',
                          'Milk' // New Milk category search query
                        ][index]);
                      },
                    ),
                  );
                }),
              ),
            ),

            // Trending Products Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Trending Products',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: 4, // Number of trending products
                itemBuilder: (context, index) {
                  return ProductItem(
                    imagePath: 'assets/images/mahmud.jpg',
                    label: 'Trending Product $index',
                    price: '10,000 IQD', // Updated price
                    onTap: () => navigateToProductDetail(context, 'Trending Product $index'),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // Latest Products Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Latest Products',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 4, // Number of latest products
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 3 / 4, // Adjust aspect ratio to prevent overflow
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => navigateToProductDetail(context, 'Latest Product $index'),
                  child: ProductItem(
                    imagePath: 'assets/images/mahmud.jpg',
                    label: 'Latest Product $index',
                    price: '12,000 IQD', // Updated price for latest products
                    onTap: () => navigateToProductDetail(context, 'Latest Product $index'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Method to navigate to the Search Page with the selected category
  void navigateToSearch(BuildContext context, String searchQuery) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchCategoryPage(searchQuery: searchQuery),
      ),
    );
  }

  // Method to navigate to the Product Detail Page
  void navigateToProductDetail(BuildContext context, String productName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(
          productName: productName,
          imagePath: 'assets/images/mahmud.jpg',
          price: '10,000 IQD', // Updated price for product detail
          description: 'This is a great product. It includes 6 pieces * 1 carton.',
        ),
      ),
    );
  }
}

// Widget for displaying a category item
class CategoryItem extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onTap;
  final double size;

  CategoryItem({
    required this.imagePath,
    required this.label,
    required this.onTap,
    this.size = 150.0, // Default size for category images
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, width: size, height: size),
          SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }
}

// Widget for displaying a product item
class ProductItem extends StatelessWidget {
  final String imagePath;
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
      child: Card(
        child: Column(
          children: [
            Image.asset(imagePath, height: 100, fit: BoxFit.cover),
            SizedBox(height: 8),
            Text(label),
            Text(price, style: TextStyle(color: Colors.green)),
          ],
        ),
      ),
    );
  }
}

// Widget for displaying the product detail page
class ProductDetailPage extends StatelessWidget {
  final String productName;
  final String imagePath;
  final String price;
  final String description;

  ProductDetailPage({
    required this.productName,
    required this.imagePath,
    required this.price,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(productName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(imagePath, height: 200, fit: BoxFit.cover),
            SizedBox(height: 16),
            Text(
              productName,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              price,
              style: TextStyle(fontSize: 20, color: Colors.green),
            ),
            SizedBox(height: 16),
            Text(
              description,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

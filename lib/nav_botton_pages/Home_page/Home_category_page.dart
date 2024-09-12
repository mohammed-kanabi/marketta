import 'dart:async'; // Required for Timer
import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Home_page/Search_category_page.dart'; // Ensure this import path is correct

class HomePagecategory extends StatefulWidget {
  @override
  _HomePagecategoryState createState() => _HomePagecategoryState();
}

class _HomePagecategoryState extends State<HomePagecategory> {
  int selectedCategoryIndex = 0; // Tracks the currently selected category
  int currentPageIndex = 0; // Tracks the current page in the PageView
  final PageController _pageController =
      PageController(); // Controller for PageView

  @override
  void initState() {
    super.initState();

    // Auto-slide the PageView images every 3 seconds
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
  }

  @override
  void dispose() {
    _pageController
        .dispose(); // Dispose of the PageController to prevent memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                        currentPageIndex = index; // Update current page index
                      });
                    },
                    children: [
                      Image.asset('assets/images/mahmud2.jpg',
                          fit: BoxFit.cover),
                      Image.asset('assets/images/deter2.jpg',
                          fit: BoxFit.cover),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(2, (index) {
                    return Container(
                      margin:
                          EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
                      width: currentPageIndex == index ? 12.0 : 8.0,
                      height: currentPageIndex == index ? 12.0 : 8.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentPageIndex == index
                            ? Colors.blue
                            : Colors.grey,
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
                'جۆرەکان', // This is the Kurdish text for "Categories"
                style: TextStyle(
                  fontFamily: 'schyler',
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
                       textStyle: TextStyle(fontFamily: 'schyler'),
                      imagePath: [
                        'assets/images/drink1.jpg',
                        'assets/images/detercat.jpg',
                        'assets/images/food.jpg',
                        'assets/images/sweet1.jpg',
                        'assets/images/Tissues1.jpg',
                        'assets/images/milk1.jpg'
                      ][index],
                      label: [
                        'خواردنەوەکان',
                        'پاککەرەوەکان',
                        'خواردن',
                        'شیرینیەکان',
                        'کلێنکسەکان',
                        'شیر'
                      ][index],
                      onTap: () {
                        setState(() {
                          selectedCategoryIndex =
                              index; // Update the selected category index
                        });
                        navigateToSearch(
                            context,
                            [
                              'خواردنەوەکان',
                              'پاککەرەوەکان',
                              'خواردن',
                              'شیرینیەکان',
                              'کلێنکسەکان',
                              'شیر'
                            ][index]);
                      },
                     
                    ),
                  );
                }),
              ),
            ),

            // Trending Products Section
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'بەرهەمە ترێندەکان',
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'schyler'),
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
                    imagePath: 'assets/images/sweet1.jpg',
                    label: 'بەرهەمە ترێندەکان $index',
                    price: '10,000 IQD', // Price of trending product
                    onTap: () => navigateToProductDetail(
                        context, 'بەرهەمە ترێندەکان $index'),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // Latest Products Section
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'نوێترین بەرهەمەکان',
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'schyler'),
              ),
            ),
            GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              shrinkWrap: true,
              physics:
                  NeverScrollableScrollPhysics(), // Prevent scrolling in GridView
              itemCount: 4, // Number of latest products
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio:
                    3 / 4, // Adjust aspect ratio to prevent overflow
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => navigateToProductDetail(
                      context, 'نوێترین بەرهەمەکان $index'),
                  child: ProductItem(
                    imagePath: 'assets/images/milk1.jpg',
                    label: 'نوێترین بەرهەمەکان $index',
                    price: '12,000 IQD', // Price of latest product
                    onTap: () => navigateToProductDetail(
                        context, 'نوێترین بەرهەمەکان $index'),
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
        builder: (context) => ProductDetailPage1(
          productName: productName,
          imagePath: 'assets/images/mahmud2.jpg',
          price: '10,000 IQD', // Price for product detail
          description:
              'ئەمە بەرهەمێکی نایاب و ناوازەیە. ١ کارتۆن  * ٦ پارچە لەخۆدەگرێت.',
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
  final TextStyle textStyle;

  CategoryItem({
    required this.imagePath,
    required this.label,
    required this.onTap,
    this.size = 150.0, // Default size for category images
    this.textStyle= const TextStyle(fontFamily: 'schyler'),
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
          Text(label,style: TextStyle(fontFamily: 'schyler'),),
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
            Text(label,style: TextStyle(fontFamily: 'schyler'),),
            Text(price, style: TextStyle(color: Colors.green)),
          ],
        ),
      ),
    );
  }
}

// Widget for displaying the product detail page
class ProductDetailPage1 extends StatelessWidget {
  final String productName;
  final String imagePath;
  final String price;
  final String description;

  ProductDetailPage1({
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
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'schyler'),
            ),
            SizedBox(height: 8),
            Text(
              price,
              style: TextStyle(
                  fontSize: 20, color: Colors.green, fontFamily: 'schyler'),
            ),
            SizedBox(height: 16),
            Text(
              description,
              style: TextStyle(fontSize: 16, fontFamily: 'schyler'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Categories_page/mycartpage.dart';
import 'package:marketta/nav_botton_pages/Home_page/Home_category_page.dart';
import 'package:marketta/nav_botton_pages/Home_page/Product_detail_item.dart';
import 'package:marketta/nav_botton_pages/Home_page/Search_home_page.dart';
import '../../navigation _bar_style/App_fader_effect_nav.dart';

// HomePage widget is the main page for displaying categories and search functionality
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Boolean flag to determine if the app is at the bottom of the screen
    const bool atBottom = true; // Set this based on your app's logic

    return Scaffold(
      // AppBar customization
      appBar: PreferredSize(
        preferredSize:
            const Size.fromHeight(150), // Adjust the height of the AppBar
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0)
              .copyWith(top: 10.0), // Add padding for AppBar
          decoration: BoxDecoration(
            color: const Color(0XFF4CC3CF), // Background color of the AppBar
            borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(30)), // Bottom border radius
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5), // Shadow color
                spreadRadius: 2, // Spread radius
                blurRadius: 5, // Blur radius
                offset: const Offset(0, 3), // Shadow offset
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(
                    30)), // Match the border radius of the AppBar
            child: AppBar(
              backgroundColor: Colors
                  .transparent, // Transparent background to show container color
              elevation: 0, // Remove default shadow
              title: const Row(
                children: [
                  Text(
                    'M',
                    style: TextStyle(
                      fontFamily: 'CustomFont', // Custom font for the title
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                      color: Colors.white, // Text color
                    ),
                  ),
                  SizedBox(width: 2),
                  Text(
                    'arketta',
                    style: TextStyle(
                      fontFamily: 'CustomFont', // Custom font for the title
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: Colors.white, // Text color
                    ),
                  ),
                  Spacer(), // Spacer to push the title to the left
                ],
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.shopping_bag_outlined,
                      color: Colors.white),
                  onPressed: () {
                    // Navigate to the MyCartPage when the cart icon is pressed
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyCartPage()),
                    );
                  },
                ),
              ],
              bottom: PreferredSize(
                preferredSize:
                    const Size.fromHeight(60), // Height of the search bar
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal:
                            16.0), // Horizontal padding inside the search container
                    decoration: BoxDecoration(
                      color: Colors
                          .white, // Background color of the search container
                      borderRadius: BorderRadius.circular(
                          30), // Rounded corners for the search container
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5), // Shadow color
                          spreadRadius: 2, // Spread radius
                          blurRadius: 5, // Blur radius
                          offset: const Offset(0, 3), // Shadow offset
                        ),
                      ],
                    ),
                    child: TextField(
                      onTap: () {
                        // Navigate to the SearchPage when the TextField is tapped
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SearchPage()),
                        );
                      },
                      decoration: const InputDecoration(
                        hintText: 'گەڕان...',
                        hintStyle: TextStyle(
                            color: Colors.grey,
                            fontFamily: 'schyler'), // Hint text color
                        prefixIcon: Icon(Icons.search,
                            color: Colors.grey), // Icon inside the TextField
                        border: InputBorder.none, // No border for the TextField
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 15.0), // Padding inside the TextField
                      ),
                      style: const TextStyle(
                          color:
                              Colors.black), // Text color inside the TextField
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      // Main content of the HomePage
      body: Stack(
        children: [
          HomePagecategory(), // Widget displaying the category content
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AppFaderEffect(
                atBottom:
                    atBottom), // Widget for fade effect based on the position
          ),
        ],
      ),
    );
  }
}

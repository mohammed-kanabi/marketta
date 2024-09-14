import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:marketta/nav_botton_pages/Categories_page/Categories_page.dart';
import 'package:marketta/nav_botton_pages/Favorites_page/favorites_page.dart';
import 'package:marketta/nav_botton_pages/Home_page/Home_page.dart';
import 'package:marketta/nav_botton_pages/Profile_page/Profile_page.dart';
import 'package:marketta/navigation%20_bar_style/App_fader_effect_nav.dart';
import 'package:navigation_view/item_navigation_view.dart';
import 'package:navigation_view/navigation_view.dart';
import 'package:shimmer/shimmer.dart';

class AppBBN extends StatefulWidget {
  // Constructor takes a boolean parameter `atBottom` to control the fade effect at the bottom.
  const AppBBN({super.key, required this.atBottom});

  final bool atBottom; // Boolean to control the fade effect at the bottom.

  @override
  _AppBBNState createState() => _AppBBNState();
}

class _AppBBNState extends State<AppBBN> {
  int _currentIndex =
      0; // Tracks the currently selected index in the navigation bar.
  late PageController _pageController; // Controller to manage page views.

  final Color _selectedItemColor =
      const Color(0XFF4CC3CF); // Color for selected navigation item.
  final Color _unselectedItemColor =
      Colors.black; // Color for unselected navigation items.

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
        initialPage:
            _currentIndex); // Initialize the PageController with the current index.
  }

  @override
  void dispose() {
    _pageController
        .dispose(); // Dispose of the PageController to free resources.
    super.dispose();
  }

  // Updates the current index when the page changes.
  void _onPageChanged(int index) {
    setState(() {
      _currentIndex =
          index; // Update the current index with the selected page index.
    });
  }

  // Handles navigation item selection and updates the page.
  void _onNavigationItemSelected(int index) {
    setState(() {
      _currentIndex =
          index; // Update the current index based on the selected navigation item.
    });
    _pageController.jumpToPage(index); // Jump to the selected page.
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context); // Retrieve the current theme.

    return Scaffold(
      // Main structure of the app with a Stack and a PageView for navigation.
      body: Stack(
        children: [
          // PageView handles the content of each page in the navigation.
          PageView(
            controller:
                _pageController, // PageController to manage page changes.
            onPageChanged: _onPageChanged, // Callback when the page is changed.
            children: [
              HomePage(), // Home page widget.
              CategoriesPage(), // Categories page widget.
              FavoritesPage(), // Favorites page widget.
              ProfilePage(), // Profile page widget.
            ],
          ),
          // Positioned widget to place the fade effect at the bottom of the screen.
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AppFaderEffect(
                atBottom: widget.atBottom), // Apply the fade effect widget.
          ),
        ],
      ),
      // Bottom navigation bar using NavigationView.
      bottomNavigationBar: NavigationView(
        onChangePage:
            _onNavigationItemSelected, // Callback when a navigation item is selected.
        backgroundColor: theme
            .scaffoldBackgroundColor, // Set background color of the navigation bar.
        borderTopColor:
            _selectedItemColor, // Set the border top color for the navigation bar.
        color: _selectedItemColor, // Set the color for the navigation bar.
        items: [
          // Define navigation items for the bottom bar with different icons.
          ItemNavigationView(
            childAfter: _buildShimmerIcon(
              IconlyBold.home, // Icon for selected Home item.
              _currentIndex == 0, // Check if the Home item is selected.
            ),
            childBefore: Icon(
              IconlyBroken.home, // Icon for unselected Home item.
              color: _unselectedItemColor, // Color for unselected items.
              size: 30,
            ),
          ),
          ItemNavigationView(
            childAfter: _buildShimmerIcon(
              IconlyBold.category, // Icon for selected Categories item.
              _currentIndex == 1, // Check if the Categories item is selected.
            ),
            childBefore: Icon(
              IconlyBroken.category, // Icon for unselected Categories item.
              color: _unselectedItemColor, // Color for unselected items.
              size: 30,
            ),
          ),
          ItemNavigationView(
            childAfter: _buildShimmerIcon(
              IconlyBold.heart, // Icon for selected Favorites item.
              _currentIndex == 2, // Check if the Favorites item is selected.
            ),
            childBefore: Icon(
              IconlyBroken.heart, // Icon for unselected Favorites item.
              color: _unselectedItemColor, // Color for unselected items.
              size: 30,
            ),
          ),
          ItemNavigationView(
            childAfter: _buildShimmerIcon(
              IconlyBold.profile, // Icon for selected Profile item.
              _currentIndex == 3, // Check if the Profile item is selected.
            ),
            childBefore: Icon(
              IconlyBroken.profile, // Icon for unselected Profile item.
              color: _unselectedItemColor, // Color for unselected items.
              size: 30,
            ),
          ),
        ],
      ),
    );
  }

  // Builds a shimmer effect icon for the selected navigation item.
  Widget _buildShimmerIcon(IconData iconData, bool isSelected) {
    return Shimmer.fromColors(
      baseColor: Colors.white, // Base color for the shimmer effect.
      highlightColor: _selectedItemColor
          .withOpacity(0.6), // Highlight color for the shimmer effect.
      enabled: isSelected, // Enable shimmer only if the item is selected.
      child: Icon(
        iconData, // Icon data passed to the widget.
        color: _selectedItemColor, // Set color for the selected icon.
        size: 35, // Size of the icon.
      ),
    );
  }
}

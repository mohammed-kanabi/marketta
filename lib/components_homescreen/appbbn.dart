import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:navigation_view/item_navigation_view.dart';
import 'package:navigation_view/navigation_view.dart';

// A custom widget that uses NavigationView from the navigation_view package.
class AppBBN extends StatelessWidget {
  // Constructor with a required boolean parameter to determine the position of the navigation bar.
  const AppBBN({
    super.key,
    required bool atBottom,
  }) : _atBottom = atBottom;

  // Private field to hold the position information (top or bottom).
  final bool _atBottom;

  @override
  Widget build(BuildContext context) {
    // Fetches the current theme data to use in styling.
    final ThemeData theme = Theme.of(context);

    return NavigationView(
      // Callback for page change events (currently not used).
      onChangePage: (c) {},
      
      // Defines the animation curve for transitions between pages.
      curve: Curves.fastEaseInToSlowEaseOut,
      
      // Sets the duration for animations.
      durationAnimation: const Duration(milliseconds: 400),
      
      // Background color of the navigation view, using the theme's scaffold background color.
      backgroundColor: theme.scaffoldBackgroundColor,
      
      // Color of the top border based on the theme brightness and position of the navigation bar.
      borderTopColor: Theme.of(context).brightness == Brightness.light
          ? _atBottom
              ? const Color(0XFF4CC3CF) // Light theme with navigation at the bottom.
              : null
          : null,
      
      // Main color of the navigation view.
      color: const Color(0XFF4CC3CF), // Custom color, replaced theme.primaryColor.
      
      // List of items to display in the navigation view.
      items: [
        ItemNavigationView(
            // Icon to show when the item is selected.
            childAfter: const Icon(
              IconlyBold.profile,
              color: Color(0XFFFFFFFF), // Color for selected state.
              size: 35,
            ),
            // Icon to show when the item is not selected.
            childBefore: const Icon(
              IconlyBroken.profile,
              color: Colors.black, // Color for unselected state.
              size: 30,
            )),
        ItemNavigationView(
            childAfter: const Icon(
              IconlyBold.heart,
              color: Color(0XFFFFFFFF), // Color for selected state.
              size: 35,
            ),
            childBefore: const Icon(
              IconlyBroken.heart,
              color: Colors.black, // Color for unselected state.
              size: 30,
            )),
        ItemNavigationView(
            childAfter: const Icon(
              IconlyBold.category,
              color: Color(0XFFFFFFFF), // Color for selected state.
              size: 35,
            ),
            childBefore: const Icon(
              IconlyBroken.category,
              color: Colors.black, // Color for unselected state.
              size: 30,
            )),
        ItemNavigationView(
            childAfter: const Icon(
              IconlyBold.home,
              color: Color(0XFFFFFFFF), // Color for selected state.
              size: 35,
            ),
            childBefore: const Icon(
              IconlyBroken.home,
              color: Colors.black, // Color for unselected state.
              size: 30,
            )),
      ],
    );
  }
}

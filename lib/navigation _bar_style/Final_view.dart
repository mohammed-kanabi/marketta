import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'AppBBN.dart';
import 'App_fader_effect_nav.dart';


/// The main view of the application with a scrollable ListView, a fading effect,
/// and a custom bottom navigation bar.
class FinalView extends StatefulWidget {
  const FinalView({super.key});

  @override
  State<FinalView> createState() => _FinalViewState();
}

class _FinalViewState extends State<FinalView> {
  late final ScrollController _scrollController; // Controller to track scroll events
  bool _atBottom = false; // Tracks whether the ListView is scrolled to the bottom

  @override
  void initState() {
    _scrollController = ScrollController(); // Initialize the scroll controller
    _scrollController.addListener(_scrollListener); // Attach the scroll listener
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose(); // Dispose the scroll controller to avoid memory leaks
    super.dispose();
  }

  /// Listener that detects scroll events and updates the `_atBottom` flag accordingly.
  void _scrollListener() {
    // Check if the ListView is scrolled to the maximum extent (bottom)
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      setState(() {
        _atBottom = true; // Update state when scrolled to the bottom
      });
    }

    // Check if the ListView is scrolled to the minimum extent (top)
    if (_scrollController.offset <=
            _scrollController.position.minScrollExtent &&
        !_scrollController.position.outOfRange) {
      setState(() {
        _atBottom = false; // Update state when scrolled to the top
      });
    }

    // Detect if the user is scrolling forward (upward)
    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      setState(() {
        _atBottom = false; // Hide the fader effect when scrolling upward
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context); // Retrieve the current theme
    return Scaffold(
      extendBody: true, // Extend the body behind the bottom navigation bar
      backgroundColor: theme.scaffoldBackgroundColor, // Set the background color to match the theme
      body: SafeArea(
        child: SizedBox.expand(
          child: Stack(
            children: [
              /// Application Body with a scrollable ListView
              Positioned.fill(
                child: ListView.builder(
                  physics: const ClampingScrollPhysics(), // Prevent overscroll behavior
                  controller: _scrollController, // Attach the scroll controller
                  itemCount: 20, // Number of items in the ListView
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text('Item ${index + 1}'), // Display item title
                      tileColor: Colors.grey[200], // Set tile background color
                    );
                  },
                ),
              ),

              /// Fader Effect that appears at the bottom when the ListView is scrolled to the end
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AppFaderEffect(atBottom: _atBottom), // Pass the `_atBottom` state to control visibility
              ),

              /// Bottom Navigation Bar
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: AppBBN(atBottom: false), // Custom bottom navigation bar
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBBN(atBottom: false), // Bottom navigation bar used for navigation
    );
  }
}

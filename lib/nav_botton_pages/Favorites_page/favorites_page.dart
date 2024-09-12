import 'package:flutter/material.dart';
import '../../navigation _bar_style/App_fader_effect_nav.dart'; // Ensure this import path is correct and that AppFaderEffect is properly defined in this file.

class FavoritesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesManager().items; // Fetch favorite items from the FavoritesManager class.
    final bool atBottom = true; // Set this based on your app's logic, this controls the visibility of the fade effect at the bottom.

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.0), // Sets the height for the custom AppBar.
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0), // Adds padding around the AppBar content.
          decoration: BoxDecoration(
            color: Color(0XFF4CC3CF), // Custom background color for the AppBar container.
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24.0), // Curved bottom left corner of the AppBar.
              bottomRight: Radius.circular(24.0), // Curved bottom right corner of the AppBar.
            ),
          ),
          child: AppBar(
            title: Center(
              child: Text(
                'بابەتە دڵخوازەکان',
                style: TextStyle(color: Colors.white,fontFamily: 'schyler'), // White text color for the title.
              ),
            ),
            backgroundColor: Colors.transparent, // Makes AppBar background transparent to show the custom container's background.
            elevation: 0, // Removes the default shadow under the AppBar.
            toolbarHeight: 125, // Custom height for the AppBar to accommodate additional content if needed.
          ),
        ),
      ),
      body: Stack(
        children: [
          // Main content that shows a list of favorite items.
          favorites.isEmpty
              ? Center(child: Text('هێشتا هیچ شتێکی دڵخوازت نییە',style: TextStyle(fontFamily: 'schyler'),)) // Shows a message when the favorites list is empty.
              : ListView.builder(
                  itemCount: favorites.length, // Number of items in the favorites list.
                  itemBuilder: (context, index) {
                    final item = favorites[index]; // Get the current favorite item.
                    return ListTile(
                      leading: Image.asset(item.image), // Display the item's image on the leading side.
                      title: Text(item.name), // Display the item's name as the title.
                    );
                  },
                ),

          // The AppFaderEffect widget is placed at the bottom of the screen.
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AppFaderEffect(atBottom: atBottom), // Controls the fade effect based on the 'atBottom' variable.
          ),
        ],
      ),
    );
  }
}

// Define a class for favorite items with a name and an image.
class FavoriteItem {
  final String name;
  final String image;

  FavoriteItem({required this.name, required this.image});
}

// Manager class to handle the list of favorite items.
class FavoritesManager {
  static final List<FavoriteItem> _favorites = []; // Static list to store favorite items.

  // Method to add an item to the favorites list.
  void addItem(FavoriteItem item) {
    _favorites.add(item);
  }

  // Method to remove an item from the favorites list by name.
  void removeItem(String itemName) {
    _favorites.removeWhere((item) => item.name == itemName);
  }

  // Getter to return the list of favorite items.
  List<FavoriteItem> get items => _favorites;
}

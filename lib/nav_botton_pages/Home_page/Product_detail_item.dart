import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Favorites_page/favorites_page.dart';
import 'package:marketta/nav_botton_pages/Home_page/Cart_page.dart';



// ProductDetailItem widget to display detailed information about a product
class ProductDetailItem extends StatefulWidget {
  final Map<String, String> item; // The product data passed to the widget

  ProductDetailItem({required this.item});

  @override
  _ProductDetailItemState createState() => _ProductDetailItemState();
}

class _ProductDetailItemState extends State<ProductDetailItem> {
  bool isInCart = false; // Track if the item is in the cart
  bool isFavorited = false; // Track the favorite status
  int rating = 0; // Track the star rating

  // Toggle the cart status of the item
  void toggleCartStatus() {
    setState(() {
      isInCart = !isInCart;
    });

    if (isInCart) {
      // Add item to cart
      final cartItem = CartItem(
        name: widget.item['name'] ?? 'ناوی بەرهەم',
        quantity: 1, // Default quantity for new items
        price: double.tryParse(widget.item['price'] ?? '0') ?? 0.0,
        
      );

      CartManager().addItem(cartItem);

      // Show a Snackbar to confirm the item was added
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.item['name']} زیاد دەکرێت بۆ سەبەتە',style: TextStyle(fontFamily: 'schyler'),),
        ),
      );
    }
  }

  // Toggle the favorite status of the item
  void toggleFavoriteStatus() {
    setState(() {
      isFavorited = !isFavorited;
    });

    if (isFavorited) {
      // Add item to favorites
      final favoriteItem = FavoriteItem(
        name: widget.item['name'] ?? 'ناوی بەرهەم',
        image: widget.item['image'] ?? '',
      );
      FavoritesManager().addItem(favoriteItem);

      // Show a Snackbar to confirm the item was added
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.item['name']} زیادکرا بۆ بەشی حەزەکانت ',style: TextStyle(fontFamily: 'schyler'),),
        ),
      );
    } else {
      // Remove the item from favorites if not favorited
      FavoritesManager().removeItem(widget.item['name'] ?? '');
    }
  }

  // Update the rating with the new value
  void updateRating(int newRating) {
    setState(() {
      rating = newRating;
    });
  }

  // Build the star rating UI
  Widget buildStarRating() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < rating ? Icons.star : Icons.star_border,
            color: index < rating ? Colors.yellow : Colors.black,
            size: 30, // Adjust the size as needed
          ),
          onPressed: () {
            updateRating(index + 1);
          },
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          padding: EdgeInsets.all(8.0),
          child: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200.withOpacity(0.6),
                borderRadius: BorderRadius.circular(30.0),
              ),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: const Color.fromARGB(255, 90, 24, 24)),
                onPressed: () {
                  Navigator.pop(context); // Navigate back
                },
              ),
            ),
            actions: [
              // Favorite icon with toggle functionality
              IconButton(
                icon: Icon(
                  isFavorited ? Icons.favorite : Icons.favorite_border,
                  color: isFavorited ? Colors.red : Colors.black,
                ),
                onPressed: toggleFavoriteStatus,
              ),
              // Rating icon to open a dialog for rating
              IconButton(
                icon: Icon(
                  Icons.star_border_outlined,
                  color: Colors.black,
                ),
                onPressed: () {
                  // Show a dialog to select a rating
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('ئەم بەرهەمە هەڵسەنگێنە',style: TextStyle(fontFamily: 'schyler'),),
                        content: buildStarRating(), // Use the star rating widget
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              color: Color(0XFF4CC3CF),
              child: Column(
                children: [
                  // Display the product image
                  Image.asset(
                    widget.item['image'] ?? 'assets/images/mahmud.jpg',
                    height: 350,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 16.0),
                  // Display the product name
                  Text(
                    widget.item['name'] ?? 'ناوی بەرهەم',
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'schyler'
                    ),
                  ),
                  SizedBox(height: 8.0),
                  // Display the product price
                  Text(
                    widget.item['price'] ?? 'نرخی بەرهەم',
                    style: TextStyle(
                      fontSize: 20.0,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'schyler'
                    ),
                  ),
                  SizedBox(height: 16.0),
                  // Display the current rating as stars
                  buildStarRating(),
                ],
              ),
            ),
          ),
          // Button to add or remove item from cart
          Container(
            color: Colors.white,
            padding: EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isInCart ? Colors.grey : Color(0XFF4CC3CF),
                padding: EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: Text(
                isInCart ? 'لە سەبەتەدایە' : 'زیادکردن بۆ سەبەتە',
                style: TextStyle(fontSize: 18.0, color: Colors.white,fontFamily: 'schyler'),
              ),
              onPressed: toggleCartStatus,
            ),
          ),
        ],
      ),
    );
  }
}

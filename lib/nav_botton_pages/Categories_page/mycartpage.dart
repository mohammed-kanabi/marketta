import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:marketta/utils/consts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyCartPage extends StatefulWidget {
  @override
  _MyCartPageState createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
  final List<CartItem> _cartItems = [];
  double totalPrice = 0.0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchCartItems();
  }

  // Fetch cart items from the backend
  Future<void> _fetchCartItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? userId =
        prefs.getInt('id'); // Assuming you store logged-in user ID here

    if (userId != null) {
      final response = await http.get(
        Uri.parse('${AppConsts.AppURL}get_cart_items.php?user_id=$userId'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success') {
          List cartData = data['cart_items'];
          setState(() {
            _cartItems.clear();
            totalPrice = 0;
            for (var item in cartData) {
              Uint8List picture = base64Decode(item['picture']);

              // Ensure price is always treated as a double
              double price = (item['price'] is int)
                  ? (item['price'] as int).toDouble()
                  : item['price'];

              int cartItemId = item['cart_item_id'];
              int quantity =
                  item['quantity'] ?? 1; // Default to 1 if quantity is null

              _cartItems.add(CartItem(
                name: item['title'],
                quantity: quantity,
                price: price,
                picture: picture,
                cartItemId: cartItemId,
              ));
              totalPrice += price * quantity;
            }
            _isLoading = false;
          });
        } else {
          setState(() {
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Update item quantity
  Future<void> _updateItemQuantity(int cartItemId, int quantity) async {
    final response = await http.post(
      Uri.parse('${AppConsts.AppURL}update_cart_item.php'),
      body: {
        'cart_item_id': cartItemId.toString(),
        'quantity': quantity.toString(),
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        _fetchCartItems(); // Reload cart after updating quantity
      }
    }
  }

  // Delete an item from the cart
  Future<void> _deleteCartItem(int cartItemId) async {
    final response = await http.post(
      Uri.parse('${AppConsts.AppURL}delete_cart_item.php'),
      body: {'cart_item_id': cartItemId.toString()},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        _fetchCartItems(); // Reload cart after deletion
      }
    }
  }

  // Clear the entire cart for the user
  Future<void> _clearCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? userId =
        prefs.getInt('id'); // Assuming you store logged-in user ID here

    if (userId != null) {
      final response = await http.post(
        Uri.parse('${AppConsts.AppURL}clear_cart_item.php'),
        body: {'user_id': userId.toString()},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success') {
          setState(() {
            _cartItems.clear();
            totalPrice = 0.0;
          });
        }
      }
    }
  }

  // Place an order
  // Place an order
  Future<void> _placeOrder() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? userId =
        prefs.getInt('id'); // Assuming you store logged-in user ID here

    if (userId != null) {
      try {
        final response = await http.post(
          Uri.parse('${AppConsts.AppURL}place_order.php'),
          body: {
            'user_id': userId.toString(),
            'total_price': totalPrice.toString(),
            'items': json.encode(_cartItems
                .map((item) => {
                      'item_id': item.cartItemId,
                      'quantity': item.quantity,
                      'price': item.price, // Include price if required by PHP
                    })
                .toList()),
          },
        );

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          if (data['status'] == 'success') {
            _clearCart(); // Clear the cart after placing the order
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Order placed successfully')),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Order failed: ${data['message']}')),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Server error: ${response.statusCode}')),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: const Color(0XFF4CC3CF),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _cartItems.isNotEmpty
              ? Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: _cartItems.length,
                        itemBuilder: (context, index) {
                          final item = _cartItems[index];
                          return ListTile(
                            leading: Image.memory(item.picture,
                                width: 50, height: 50),
                            title: Text(item.name),
                            subtitle: Text(
                                '${item.quantity} x ${item.price.toStringAsFixed(2)} IQD'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: () {
                                    if (item.quantity > 1) {
                                      setState(() {
                                        item.quantity--;
                                        totalPrice -= item.price;
                                      });
                                      _updateItemQuantity(
                                          item.cartItemId, item.quantity);
                                    }
                                  },
                                ),
                                Text('${item.quantity}'),
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: () {
                                    setState(() {
                                      item.quantity++;
                                      totalPrice += item.price;
                                    });
                                    _updateItemQuantity(
                                        item.cartItemId, item.quantity);
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () {
                                    _deleteCartItem(item.cartItemId);
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:', style: TextStyle(fontSize: 18)),
                          Text('IQD ${totalPrice.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _clearCart,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                              ),
                              child: const Text(
                                'Clear Cart',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _placeOrder,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0XFF4CC3CF),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                              ),
                              child: const Text(
                                'Place Order',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 8.0),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MyOrdersPage()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0XFF4CC3CF),
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                        ),
                        child: const Text(
                          'View Orders',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                )
              : const Center(child: Text('No items in the cart')),
    );
  }
}

class CartItem {
  String name;
  int quantity;
  double price;
  Uint8List picture;
  int cartItemId;

  CartItem({
    required this.name,
    required this.quantity,
    required this.price,
    required this.picture,
    required this.cartItemId,
  });
}

class MyOrdersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Placeholder for the orders page
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: const Color(0XFF4CC3CF),
      ),
      body: const Center(child: Text('Order history will be displayed here.')),
    );
  }
}

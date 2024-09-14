import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:marketta/nav_botton_pages/Categories_page/mycartpage.dart';
import 'package:marketta/utils/consts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  void addItem(CartItem item) {
    final existingItem = _cartItems.firstWhere(
      (cartItem) => cartItem.id == item.id,
      orElse: () =>
          CartItem(id: 0, name: '', price: 0.0, quantity: 0, picture: ''),
    );

    if (existingItem.id != 0) {
      existingItem.quantity += 1;
    } else {
      _cartItems.add(item);
    }
  }

  void removeItem(int index) {
    _cartItems.removeAt(index);
  }

  void clearCart() {
    _cartItems.clear();
  }

  double get totalPrice {
    return _cartItems.fold(
        0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  Future<void> loadCartItems(int userId) async {
    final response = await http.get(
        Uri.parse('${AppConsts.AppURL}get_cart_items.php?user_id=$userId'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      _cartItems.clear();
      for (var item in data) {
        _cartItems.add(CartItem(
          id: item['id'],
          name: item['title'],
          price: item['price'],
          quantity: item['quantity'],
          picture: item['picture'],
        ));
      }
    } else {
      throw Exception('Failed to load cart items');
    }
  }
}

class CartItem {
  final int id;
  final String name;
  final double price;
  int quantity;
  final String picture;

  CartItem(
      {required this.id,
      required this.name,
      required this.price,
      required this.quantity,
      required this.picture});
}

class OrderManager {
  static final OrderManager _instance = OrderManager._internal();
  factory OrderManager() => _instance;
  OrderManager._internal();

  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  void addOrder(Order order) {
    _orders.add(order);
  }
}

class Order {
  final List<CartItem> items;
  final double totalPrice;

  Order({required this.items, required this.totalPrice});
}

class ProductDetailItem extends StatefulWidget {
  final Map<String, dynamic> item;

  ProductDetailItem({required this.item});

  @override
  _ProductDetailItemState createState() => _ProductDetailItemState();
}

class _ProductDetailItemState extends State<ProductDetailItem> {
  bool isInCart = false;
  bool isFavorited = false;
  int rating = 0;
  int userId = -1;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  void _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt('id') ?? -1;
    });
  }

  void toggleCartStatus() async {
    setState(() {
      isInCart = !isInCart;
    });

    if (isInCart) {
      final cartItem = CartItem(
        id: widget.item['id'],
        name: widget.item['title'] ?? 'No Name',
        quantity: 1,
        price: double.tryParse(widget.item['price'].toString()) ?? 0.0,
        picture: widget.item['picture'] ?? '',
      );
      CartManager().addItem(cartItem);

      final response = await http.post(
        Uri.parse('${AppConsts.AppURL}add_to_cart.php'),
        body: {
          'user_id': userId.toString(),
          'item_id': widget.item['id'].toString(),
        },
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (responseData['status'] == 'success') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${widget.item['title']} زیادکرا بۆ سەبەتە'),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Failed to add item to cart: ${responseData['message']}'),
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to communicate with the server'),
          ),
        );
      }
    } else {
      CartManager().removeItem(
          CartManager().cartItems.indexWhere((i) => i.id == widget.item['id']));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.item['title']} سڕایەوە'),
        ),
      );
    }
  }

  void updateRating(int newRating) {
    setState(() {
      rating = newRating;
    });
  }

  Widget buildStarRating() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < rating ? Icons.star : Icons.star_border,
            color: index < rating ? Colors.yellow : Colors.black,
            size: 30,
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
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,
              color: Color.fromARGB(255, 90, 24, 24)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              isFavorited ? Icons.favorite : Icons.favorite_border,
              color: isFavorited ? Colors.red : Colors.black,
            ),
            onPressed: () {
              setState(() {
                isFavorited = !isFavorited;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.star_border_outlined, color: Colors.black),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('ئەم بەرهەمە هەڵبسەنگێنە',
                        style: TextStyle(fontFamily: 'schyler')),
                    content: buildStarRating(),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              color: const Color(0XFF4CC3CF),
              child: Column(
                children: [
                  widget.item['picture'] != null
                      ? Image.memory(
                          base64Decode(widget.item['picture']),
                          height: 350,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : const SizedBox(
                          height: 350,
                          child: Center(child: Text("No Image Available")),
                        ),
                  const SizedBox(height: 16.0),
                  Text(
                    widget.item['title'] ?? 'No Title',
                    style: const TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'schyler',
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'نرخ: \$${widget.item['price']?.toString() ?? 'No Price'}',
                    style: const TextStyle(
                      fontSize: 20.0,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'schyler',
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      widget.item['description'] ?? 'No Description',
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Colors.white,
                        fontFamily: 'schyler',
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  buildStarRating(),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isInCart ? Colors.grey : const Color(0XFF4CC3CF),
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    minimumSize: const Size(
                        double.infinity, 48), // Set width to infinity
                  ),
                  onPressed: userId < 0 ? null : toggleCartStatus,
                  child: Text(
                    isInCart ? 'لە سەبەتەدایە' : 'زیادکردن بۆ سەبەتە',
                    style: const TextStyle(
                      fontSize: 18.0,
                      color: Colors.white,
                      fontFamily: 'schyler',
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyCartPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0XFF4CC3CF),
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    minimumSize: const Size(
                        double.infinity, 48), // Set width to infinity
                  ),
                  child: const Text(
                    'بینینی سەبەتە',
                    style: TextStyle(
                      fontSize: 18.0,
                      color: Colors.white,
                      fontFamily: 'schyler',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

// Main application entry point
void main() {
  runApp(MaterialApp(
    home: MyCartPage(),
  ));
}

class MyCartPage extends StatefulWidget {
  @override
  _MyCartPageState createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
  // Initialize the CartManager
  final CartManager _cartManager = CartManager();

  @override
  Widget build(BuildContext context) {
    final cartItems = _cartManager.cartItems;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'سەبەتەکەم',
          style: TextStyle(color: Colors.white,fontFamily: 'schyler'),
        ),
        backgroundColor: Color(0XFF4CC3CF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        toolbarHeight: 80,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Display cart items or a message if the cart is empty
            Expanded(
              child: cartItems.isNotEmpty
                  ? ListView.separated(
                      itemCount: cartItems.length,
                      separatorBuilder: (context, index) => Divider(),
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
                        return ListTile(
                          title: Text(item.name),
                          subtitle: Text(':ژمارەی بابەتەکە ${item.quantity}',style: TextStyle(fontFamily: 'schyler'),),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(':نرخ ${item.price * item.quantity} IQD',style: TextStyle(fontFamily: 'schyler'),),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  setState(() {
                                    _cartManager.removeItem(index);
                                  });
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    )
                  : Center(child: Text('هیچ شتێک لەناو سەبەتەکە نییە',style: TextStyle(fontFamily: 'schyler'))),
            ),
            // Display total price
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('کۆیی گشتی', style: TextStyle(fontSize: 22, color: Colors.black,fontFamily: 'schyler')),
                  Text('IQD ${_cartManager.totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
            // Buttons to delete all items or send the order
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _cartManager.clearCart();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                      ),
                      child: Text(
                        'هەمووی بسڕەوە',
                        style: TextStyle(color: Colors.white, fontSize: 18,fontFamily: 'schyler'),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.0),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (_cartManager.cartItems.isNotEmpty) {
                            // Create an order and add it to the OrderManager
                            final order = Order(
                              items: List.from(_cartManager.cartItems),
                              totalPrice: _cartManager.totalPrice,
                            );
                            OrderManager().addOrder(order);

                            // Clear the cart
                            _cartManager.clearCart();
                            
                            // Show a confirmation SnackBar
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('داواکاری بە سەرکەوتوویی نێردراوە',style: TextStyle(fontFamily: 'schyler'))),
                            );
                          }
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFF4CC3CF),
                        padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                      ),
                      child: Text(
                        'ناردنی داواکاری',
                        style: TextStyle(color: Colors.white, fontSize: 18,fontFamily: 'schyler'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Button to view orders
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyOrdersPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0XFF4CC3CF),
                  padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
                child: Text(
                  'بینینی داواکارییەکان',
                  style: TextStyle(color: Colors.white, fontSize: 18,fontFamily: 'schyler'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// CartManager class to handle cart operations
class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  void addItem(CartItem item) {
    _cartItems.add(item);
  }

  void removeItem(int index) {
    _cartItems.removeAt(index);
  }

  void clearCart() {
    _cartItems.clear();
  }

  double get totalPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }
}

// CartItem class to represent an item in the cart
class CartItem {
  final String name;
  final int quantity;
  final double price;

  CartItem({required this.name, required this.quantity, required this.price});

  // Convert CartItem to a map for easy display
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'quantity': quantity,
      'price': price,
      'totalPrice': price * quantity,
    };
  }
}

// OrderManager class to manage orders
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

// Order class to represent an order
class Order {
  final List<CartItem> items;
  final double totalPrice;

  Order({required this.items, required this.totalPrice});
}

// MyOrdersPage class to display the list of orders
class MyOrdersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final orders = OrderManager().orders;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('داواکاریەکەم', style: TextStyle(color: Colors.white,fontFamily: 'schyler')),
        backgroundColor: Color(0XFF4CC3CF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        toolbarHeight: 80,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: orders.isNotEmpty
            ? ListView.builder(
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      title: Text('داواکاریی ${index + 1}',style: TextStyle(fontFamily: 'schyler')),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: order.items.map((item) {
                          return Text('${item.name} x ${item.quantity}');
                        }).toList(),
                      ),
                      trailing: Text('کۆیی گشتی: ${order.totalPrice.toStringAsFixed(2)} IQD',style: TextStyle(fontFamily: 'schyler')),
                    ),
                  );
                },
              )
            : Center(child: Text('هیچ داواکاریەک نەدۆزراوەتەوە',style: TextStyle(fontFamily: 'schyler'))),
      ),
    );
  }
}

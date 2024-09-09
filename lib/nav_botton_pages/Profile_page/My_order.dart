import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Home_page/Cart_page.dart';


class MyOrdersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Retrieve the list of orders from OrderManager
    final orders = OrderManager().orders;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'My Orders',
          style: TextStyle(color: Colors.white), // Text color for the AppBar title
        ),
        backgroundColor: Color(0XFF4CC3CF), // Background color for the AppBar
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)), // Rounded bottom corners
        ),
        toolbarHeight: 80, // Height of the AppBar
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding around the body
        child: orders.isNotEmpty // Check if there are any orders
            ? ListView.builder(
                itemCount: orders.length, // Number of items in the ListView
                itemBuilder: (context, index) {
                  final order = orders[index]; // Retrieve the order at the given index
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8.0), // Margin for the Card
                    child: ListTile(
                      title: Text('Order ${index + 1}'), // Title of the ListTile
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: order.items.map((item) {
                          return Text('${item.name} x ${item.quantity}'); // Display each item in the order
                        }).toList(),
                      ),
                      trailing: Text('Total: ${order.totalPrice.toStringAsFixed(2)} IQD'), // Total price of the order
                    ),
                  );
                },
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/empty.jpg', // Placeholder image when no orders are available
                      width: 150,
                      height: 150,
                    ),
                    SizedBox(height: 16.0), // Spacing between image and other content
                    // Optionally add a text widget here to indicate no orders are present
                  ],
                ),
              ),
      ),
    );
  }
}

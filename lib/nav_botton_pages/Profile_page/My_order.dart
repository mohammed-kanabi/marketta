import 'package:flutter/material.dart';
import 'package:marketta/nav_botton_pages/Home_page/Product_detail_item.dart';

class MyOrdersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Retrieve the list of orders from OrderManager
    final orders = OrderManager().orders;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'داواکاریەکانم',
          style: TextStyle(
              color: Colors.white,
              fontFamily: 'schyler'), // Text color for the AppBar title
        ),
        backgroundColor:
            const Color(0XFF4CC3CF), // Background color for the AppBar
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20)), // Rounded bottom corners
        ),
        toolbarHeight: 80, // Height of the AppBar
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding around the body
        child: orders.isNotEmpty // Check if there are any orders
            ? ListView.builder(
                itemCount: orders.length, // Number of items in the ListView
                itemBuilder: (context, index) {
                  final order =
                      orders[index]; // Retrieve the order at the given index
                  return Card(
                    margin: const EdgeInsets.symmetric(
                        vertical: 8.0), // Margin for the Card
                    child: ListTile(
                      title: Text(
                        'داواکاری ${index + 1}',
                        style: const TextStyle(fontFamily: 'schyler'),
                      ), // Title of the ListTile
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: order.items.map((item) {
                          return Text(
                              '${item.name} x ${item.quantity}'); // Display each item in the order
                        }).toList(),
                      ),
                      trailing: Text(
                        ':کۆی گشتی ${order.totalPrice.toStringAsFixed(2)} IQD',
                        style: const TextStyle(fontFamily: 'schyler'),
                      ), // Total price of the order
                    ),
                  );
                },
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/empty1.jpg', // Placeholder image when no orders are available
                      width: 200,
                      height: 200,
                    ),
                    const SizedBox(height: 16.0),
                    const Center(
                        child: Text(
                      'داواکاری نیە',
                      style: TextStyle(fontFamily: 'schyler'),
                    ))
                  ],
                ),
              ),
      ),
    );
  }
}

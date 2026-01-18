import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data
    final orders = [
      {'id': '1920', 'date': '2023-10-26', 'total': 150.00, 'status': 'Delivered'},
      {'id': '1921', 'date': '2023-11-02', 'total': 85.50, 'status': 'Processing'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return ListTile(
            leading: const Icon(Icons.inventory_2),
            title: Text('Order #${order['id']}'),
            subtitle: Text('${order['date']} - ${order['status']}'),
            trailing: Text('\$${order['total']}'),
          );
        },
      ),
    );
  }
}

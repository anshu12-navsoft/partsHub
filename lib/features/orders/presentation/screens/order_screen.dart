import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Orders extends StatelessWidget {
  final String? orderId;

  const Orders({super.key, this.orderId});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 600;

    if (orderId == null) {
      final orders = List.generate(
        20,
        (index) => {
          "id": (index + 1).toString(),
          "customer": "Customer ${index + 1}",
          "amount": (1000 + index * 150),
          "status": index % 3 == 0
              ? "Delivered"
              : index % 3 == 1
                  ? "Pending"
                  : "Cancelled",
          "date": "25 Feb 2026",
        },
      );

      return Scaffold(
        appBar: AppBar(title: const Text("Orders")),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: isTablet
              ? GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Tablet: 2 columns
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 3,
                  ),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    return _orderCard(context, orders[index]);
                  },
                )
              : ListView.separated(
                  itemCount: orders.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return _orderCard(context, orders[index]);
                  },
                ),
        ),
      );
    }

    // Order Details Screen
    return Scaffold(
      appBar: AppBar(title: Text("Order #$orderId")),
      body: Center(
        child: Text(
          "Details for Order #$orderId",
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }

  Widget _orderCard(BuildContext context, Map<String, dynamic> order) {
    Color statusColor;

    switch (order["status"]) {
      case "Delivered":
        statusColor = Colors.green;
        break;
      case "Pending":
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.red;
    }

    return InkWell(
      onTap: () {
        context.push('/orders/${order["id"]}');
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              blurRadius: 8,
              color: Colors.grey.withOpacity(0.1),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.blue.shade100,
              child: Text(
                "#${order["id"]}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 16),

            /// Order Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order["customer"],
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text("Amount: ₹${order["amount"]}"),
                  const SizedBox(height: 4),
                  Text("Date: ${order["date"]}"),
                ],
              ),
            ),

            /// Status
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                order["status"],
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
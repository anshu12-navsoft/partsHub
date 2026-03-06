import 'package:flutter/material.dart';

class ActiveOrdersCard extends StatelessWidget {
  final int count;

  const ActiveOrdersCard({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.local_shipping, color: Colors.blue),
            const SizedBox(height: 8),
            Text(
              "$count Active Orders",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
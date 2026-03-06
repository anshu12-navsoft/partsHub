import 'package:flutter/material.dart';

class RevenueChart extends StatelessWidget {
  final double revenue;

  const RevenueChart({super.key, required this.revenue});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        "Revenue\nAED ${revenue.toStringAsFixed(0)}",
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class AssignedClaimCard extends StatelessWidget {
  final String claimId;
  final String vehicle;

  const AssignedClaimCard({
    super.key,
    required this.claimId,
    required this.vehicle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: const Icon(Icons.car_repair, color: Colors.orange),
        title: Text(claimId),
        subtitle: Text(vehicle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
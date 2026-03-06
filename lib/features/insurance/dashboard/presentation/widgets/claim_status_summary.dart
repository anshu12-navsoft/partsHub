import 'package:flutter/material.dart';
import '../../domain/entities/insurance_kpi.dart';

class ClaimStatusSummary extends StatelessWidget {
  final InsuranceKpi kpi;

  const ClaimStatusSummary({super.key, required this.kpi});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(child: _StatusItem(label: 'Approved', value: kpi.approved, color: const Color(0xFF00D4AA))),
          _divider(),
          Expanded(child: _StatusItem(label: 'Pending',  value: kpi.pending,  color: const Color(0xFFF59E0B))),
          _divider(),
          Expanded(child: _StatusItem(label: 'Rejected', value: kpi.rejected, color: const Color(0xFFEF4444))),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 40,
        color: Colors.white.withOpacity(0.08),
      );
}

class _StatusItem extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatusItem({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: TextStyle(
            color: color,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.45),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
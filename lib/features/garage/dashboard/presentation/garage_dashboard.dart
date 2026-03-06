import 'package:flutter/material.dart';

import '../data/datasources/garage_dashboard_remote_datasource.dart';
import '../data/repositories/garage_dashboard_repository_impl.dart';
import '../domain/entities/garage_dashboard_stats.dart';
import '../domain/usecases/get_garage_dashboard_stats.dart';
import 'widgets/assigned_claim_card.dart';
import 'widgets/earnings_summary.dart';

class GarageDashboard extends StatefulWidget {
  const GarageDashboard({super.key});

  @override
  State<GarageDashboard> createState() => _GarageDashboardState();
}

class _GarageDashboardState extends State<GarageDashboard> {
  late final GetGarageDashboardStats getDashboardStats;
  GarageDashboardStats? stats;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    final repository = GarageDashboardRepositoryImpl(
      GarageDashboardRemoteDatasourceImpl(),
    );

    getDashboardStats = GetGarageDashboardStats(repository);

    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    final data = await getDashboardStats();
    setState(() {
      stats = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EarningsSummary(earnings: stats!.totalEarnings),
            const SizedBox(height: 24),
            const Text(
              "Assigned Claims",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            AssignedClaimCard(
              claimId: "CLM-2041",
              vehicle: "Nissan Patrol 2021",
            ),
          ],
        ),
      ),
    );
  }
}
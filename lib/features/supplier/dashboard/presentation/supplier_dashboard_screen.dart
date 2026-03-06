import 'package:flutter/material.dart';

import '../data/datasources/supplier_dashboard_remote_datasource.dart';
import '../data/repositories/supplier_dashboard_repository_impl.dart';
import '../domain/entities/supplier_dashboard_stats.dart';
import '../domain/usecases/get_supplier_dashboard_stats.dart';
import 'widgets/active_orders_card.dart';
import 'widgets/revenue_chart.dart';

class SupplierDashboard extends StatefulWidget {
  const SupplierDashboard({super.key});

  @override
  State<SupplierDashboard> createState() => _SupplierDashboardState();
}

class _SupplierDashboardState extends State<SupplierDashboard> {
  late final GetSupplierDashboardStats getDashboardStats;
  SupplierDashboardStats? stats;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    final repository = SupplierDashboardRepositoryImpl(
      SupplierDashboardRemoteDatasourceImpl(),
    );

    getDashboardStats = GetSupplierDashboardStats(repository);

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
            RevenueChart(revenue: stats!.totalRevenue),
            const SizedBox(height: 24),
            ActiveOrdersCard(count: stats!.activeOrders),
          ],
        ),
      ),
    );
  }
}
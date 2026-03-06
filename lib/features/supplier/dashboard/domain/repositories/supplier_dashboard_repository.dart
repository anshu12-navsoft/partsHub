import '../entities/supplier_dashboard_stats.dart';

abstract class SupplierDashboardRepository {
  Future<SupplierDashboardStats> getDashboardStats();
}
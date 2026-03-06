import '../../domain/entities/supplier_dashboard_stats.dart';

class SupplierDashboardStatsModel extends SupplierDashboardStats {
  const SupplierDashboardStatsModel({
    required super.activeOrders,
    required super.deliveredOrders,
    required super.totalRevenue,
  });

  factory SupplierDashboardStatsModel.fromJson(
      Map<String, dynamic> json) {
    return SupplierDashboardStatsModel(
      activeOrders: json['active_orders'],
      deliveredOrders: json['delivered_orders'],
      totalRevenue: (json['total_revenue'] as num).toDouble(),
    );
  }
}
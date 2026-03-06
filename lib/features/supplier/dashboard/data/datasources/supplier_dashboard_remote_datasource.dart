abstract class SupplierDashboardRemoteDatasource {
  Future<Map<String, dynamic>> fetchDashboardStats();
}

class SupplierDashboardRemoteDatasourceImpl
    implements SupplierDashboardRemoteDatasource {
  @override
  Future<Map<String, dynamic>> fetchDashboardStats() async {
    await Future.delayed(const Duration(seconds: 1));

    return {
      "active_orders": 12,
      "delivered_orders": 48,
      "total_revenue": 154000.0,
    };
  }
}
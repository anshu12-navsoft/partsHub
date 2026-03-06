abstract class GarageDashboardRemoteDatasource {
  Future<Map<String, dynamic>> fetchDashboardStats();
}

class GarageDashboardRemoteDatasourceImpl
    implements GarageDashboardRemoteDatasource {
  @override
  Future<Map<String, dynamic>> fetchDashboardStats() async {
    await Future.delayed(const Duration(seconds: 1));

    return {
      "assigned_claims": 14,
      "completed_jobs": 9,
      "total_earnings": 68500.0,
    };
  }
}
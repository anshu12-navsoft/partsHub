import '../models/insurance_kpi_model.dart';

abstract class DashboardRemoteDatasource {
  Future<InsuranceKpiModel> fetchDashboardStats();
}

class DashboardRemoteDatasourceImpl implements DashboardRemoteDatasource {
  @override
  Future<InsuranceKpiModel> fetchDashboardStats() async {
    await Future.delayed(const Duration(seconds: 1));
    return InsuranceKpiModel.mock();
  }
}
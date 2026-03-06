import '../entities/insurance_kpi.dart';

abstract class DashboardRepository {
  Future<InsuranceKpi> getDashboardStats();
}
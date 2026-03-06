import '../entities/insurance_kpi.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardStats {
  final DashboardRepository repository;

  GetDashboardStats(this.repository);

  Future<InsuranceKpi> call() => repository.getDashboardStats();
}
import '../../domain/entities/insurance_kpi.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDatasource datasource;

  DashboardRepositoryImpl(this.datasource);

  @override
  Future<InsuranceKpi> getDashboardStats() {
    return datasource.fetchDashboardStats();
  }
}
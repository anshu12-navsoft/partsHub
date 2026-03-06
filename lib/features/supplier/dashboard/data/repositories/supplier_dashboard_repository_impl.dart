import '../../domain/entities/supplier_dashboard_stats.dart';
import '../../domain/repositories/supplier_dashboard_repository.dart';
import '../datasources/supplier_dashboard_remote_datasource.dart';
import '../models/supplier_dashboard_stats_model.dart';

class SupplierDashboardRepositoryImpl
    implements SupplierDashboardRepository {
  final SupplierDashboardRemoteDatasource datasource;

  SupplierDashboardRepositoryImpl(this.datasource);

  @override
  Future<SupplierDashboardStats> getDashboardStats() async {
    final json = await datasource.fetchDashboardStats();
    return SupplierDashboardStatsModel.fromJson(json);
  }
}
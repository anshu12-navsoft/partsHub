import '../../domain/entities/garage_dashboard_stats.dart';
import '../../domain/repositories/garage_dashboard_repository.dart';
import '../datasources/garage_dashboard_remote_datasource.dart';
import '../models/garage_dashboard_stats_model.dart';

class GarageDashboardRepositoryImpl
    implements GarageDashboardRepository {
  final GarageDashboardRemoteDatasource datasource;

  GarageDashboardRepositoryImpl(this.datasource);

  @override
  Future<GarageDashboardStats> getDashboardStats() async {
    final json = await datasource.fetchDashboardStats();
    return GarageDashboardStatsModel.fromJson(json);
  }
}
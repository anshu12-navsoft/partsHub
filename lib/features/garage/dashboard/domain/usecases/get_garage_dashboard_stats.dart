import '../entities/garage_dashboard_stats.dart';
import '../repositories/garage_dashboard_repository.dart';

class GetGarageDashboardStats {
  final GarageDashboardRepository repository;

  GetGarageDashboardStats(this.repository);

  Future<GarageDashboardStats> call() {
    return repository.getDashboardStats();
  }
}
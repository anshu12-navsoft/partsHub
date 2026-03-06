import '../entities/garage_dashboard_stats.dart';

abstract class GarageDashboardRepository {
  Future<GarageDashboardStats> getDashboardStats();
}
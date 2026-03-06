import '../../domain/entities/garage_dashboard_stats.dart';

class GarageDashboardStatsModel extends GarageDashboardStats {
  const GarageDashboardStatsModel({
    required super.assignedClaims,
    required super.completedJobs,
    required super.totalEarnings,
  });

  factory GarageDashboardStatsModel.fromJson(Map<String, dynamic> json) {
    return GarageDashboardStatsModel(
      assignedClaims: json['assigned_claims'],
      completedJobs: json['completed_jobs'],
      totalEarnings: (json['total_earnings'] as num).toDouble(),
    );
  }
}
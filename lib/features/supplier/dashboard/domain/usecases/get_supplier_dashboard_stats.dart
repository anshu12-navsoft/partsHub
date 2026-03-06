import '../entities/supplier_dashboard_stats.dart';
import '../repositories/supplier_dashboard_repository.dart';

class GetSupplierDashboardStats {
  final SupplierDashboardRepository repository;

  GetSupplierDashboardStats(this.repository);

  Future<SupplierDashboardStats> call() {
    return repository.getDashboardStats();                 
  }                                                                                                                                                                                                                                                                                                                                                                                              
}
import '../../domain/entities/insurance_kpi.dart';

class InsuranceKpiModel extends InsuranceKpi {
  const InsuranceKpiModel({
    required super.totalClaims,
    required super.approved,
    required super.pending,
    required super.rejected,
    required super.totalCostSaved,
    required super.premiumCollected,
    required super.claimsPaid,
    required super.monthlyData,
    required super.recentClaims,
  });

  static InsuranceKpiModel mock() {
    return const InsuranceKpiModel(
      totalClaims: 1248,
      approved: 1012,
      pending: 186,
      rejected: 50,
      totalCostSaved: 2400000,
      premiumCollected: 8750000,
      claimsPaid: 6350000,
      monthlyData: [
        MonthlyClaim(month: 'Jan', claims: 95,  amount: 480000),
        MonthlyClaim(month: 'Feb', claims: 112, amount: 560000),
        MonthlyClaim(month: 'Mar', claims: 88,  amount: 440000),
        MonthlyClaim(month: 'Apr', claims: 134, amount: 670000),
        MonthlyClaim(month: 'May', claims: 156, amount: 780000),
        MonthlyClaim(month: 'Jun', claims: 142, amount: 710000),
        MonthlyClaim(month: 'Jul', claims: 178, amount: 890000),
        MonthlyClaim(month: 'Aug', claims: 165, amount: 825000),
        MonthlyClaim(month: 'Sep', claims: 143, amount: 715000),
        MonthlyClaim(month: 'Oct', claims: 35,  amount: 175000),
      ],
      recentClaims: [
        RecentClaim(id: 'CLM-2024-1248', type: 'Motor Accident',  amount: 'AED 15,400',  status: ClaimStatus.approved, date: 'Oct 27'),
        RecentClaim(id: 'CLM-2024-1247', type: 'Medical Expense', amount: 'AED 8,200',   status: ClaimStatus.pending,  date: 'Oct 26'),
        RecentClaim(id: 'CLM-2024-1246', type: 'Property Damage', amount: 'AED 32,000',  status: ClaimStatus.approved, date: 'Oct 25'),
        RecentClaim(id: 'CLM-2024-1245', type: 'Life Insurance',  amount: 'AED 120,000', status: ClaimStatus.rejected, date: 'Oct 24'),
      ],
    );
  }
}
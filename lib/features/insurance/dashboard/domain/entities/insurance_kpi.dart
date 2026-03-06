enum ClaimStatus { approved, pending, rejected }

class MonthlyClaim {
  final String month;
  final int claims;
  final double amount;

  const MonthlyClaim({
    required this.month,
    required this.claims,
    required this.amount,
  });
}

class RecentClaim {
  final String id;
  final String type;
  final String amount;
  final ClaimStatus status;
  final String date;

  const RecentClaim({
    required this.id,
    required this.type,
    required this.amount,
    required this.status,
    required this.date,
  });
}

class InsuranceKpi {
  final int totalClaims;
  final int approved;
  final int pending;
  final int rejected;
  final double totalCostSaved;
  final double premiumCollected;
  final double claimsPaid;
  final List<MonthlyClaim> monthlyData;
  final List<RecentClaim> recentClaims;

  const InsuranceKpi({
    required this.totalClaims,
    required this.approved,
    required this.pending,
    required this.rejected,
    required this.totalCostSaved,
    required this.premiumCollected,
    required this.claimsPaid,
    required this.monthlyData,
    required this.recentClaims,
  });
}
import 'package:flutter/material.dart';
import '../data/datasources/dashboard_remote_datasource.dart';
import '../data/repositories/dashboard_repository_impl.dart';
import '../domain/entities/insurance_kpi.dart';
import '../domain/usecases/get_dashboard_stats.dart';
import 'widgets/claim_status_summary.dart';
import 'widgets/cost_saving_chart.dart';
import 'widgets/kpi_card.dart';

class InsuranceDashboardScreen extends StatefulWidget {
  const InsuranceDashboardScreen({super.key});

  @override
  State<InsuranceDashboardScreen> createState() => _InsuranceDashboardScreenState();
}

class _InsuranceDashboardScreenState extends State<InsuranceDashboardScreen>
    with TickerProviderStateMixin {

  // ── Animation controllers ──────────────────────────────────────────────────
  late final AnimationController _fadeCtrl;
  late final AnimationController _pulseCtrl;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _pulseAnim;

  // ── State ──────────────────────────────────────────────────────────────────
  InsuranceKpi? _kpi;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();

    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);

    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _pulseAnim = Tween<double>(begin: 0.97, end: 1.02).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );

    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final useCase = GetDashboardStats(
        DashboardRepositoryImpl(
          DashboardRemoteDatasourceImpl(),
        ),
      );
      final data = await useCase.call();
      if (mounted) {
        setState(() {
          _kpi = data;
          _isLoading = false;
        });
        _fadeCtrl.forward();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return _buildLoader();
    if (_error != null) return _buildError();
    return _buildDashboard(_kpi!);
  }

  // ── Loader ─────────────────────────────────────────────────────────────────

  Widget _buildLoader() {
    return const Center(
      child: CircularProgressIndicator(color: Color(0xFF00D4AA)),
    );
  }

  // ── Error ──────────────────────────────────────────────────────────────────

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: Color(0xFFEF4444), size: 48),
          const SizedBox(height: 16),
          Text(
            'Failed to load dashboard',
            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 16),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              setState(() { _isLoading = true; _error = null; });
              _loadData();
            },
            child: const Text('Retry', style: TextStyle(color: Color(0xFF00D4AA))),
          ),
        ],
      ),
    );
  }

  // ── Dashboard ──────────────────────────────────────────────────────────────

  Widget _buildDashboard(InsuranceKpi kpi) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildAppBar(),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                _buildHeroCard(kpi),
                const SizedBox(height: 24),
                _buildKpiRow(kpi),
                const SizedBox(height: 24),
                _sectionTitle('Claims Overview'),
                const SizedBox(height: 14),
                ClaimStatusSummary(kpi: kpi),
                const SizedBox(height: 24),
                _sectionTitle('Monthly Trend'),
                const SizedBox(height: 14),
                CostSavingChart(monthlyData: kpi.monthlyData),
                const SizedBox(height: 24),
                _sectionTitle('Financial Summary'),
                const SizedBox(height: 14),
                _buildFinancialRow(kpi),
                const SizedBox(height: 24),
                _buildRecentHeader(),
                const SizedBox(height: 12),
                _buildRecentClaims(kpi.recentClaims),
                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ── App Bar ────────────────────────────────────────────────────────────────

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: const Color(0xFF0A0E1A),
      expandedHeight: 100,
      pinned: true,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Good morning,',
                      style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Insurance Hub',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                _notifBell(),
                const SizedBox(width: 12),
                _avatar(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _notifBell() {
    return Stack(
      children: [
        Container(
          width: 42, height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFF1C2333),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.notifications_outlined, color: Colors.white70, size: 20),
        ),
        Positioned(
          top: 8, right: 8,
          child: Container(
            width: 8, height: 8,
            decoration: const BoxDecoration(color: Color(0xFF00D4AA), shape: BoxShape.circle),
          ),
        ),
      ],
    );
  }

  Widget _avatar() {
    return Container(
      width: 42, height: 42,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text('AS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
      ),
    );
  }

  // ── Hero Card ──────────────────────────────────────────────────────────────

  Widget _buildHeroCard(InsuranceKpi kpi) {
    return ScaleTransition(
      scale: _pulseAnim,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF00D4AA), Color(0xFF00A878)],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00D4AA).withOpacity(0.3),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.shield_outlined, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Total Cost Saved',
                  style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'YTD',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'AED ${_formatAmount(kpi.totalCostSaved)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${kpi.totalClaims} total claims processed',
              style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // ── KPI Row ────────────────────────────────────────────────────────────────

  Widget _buildKpiRow(InsuranceKpi kpi) {
    return Row(
      children: [
        Expanded(
          child: KpiCard(
            label: 'Total Claims',
            value: kpi.totalClaims.toString(),
            icon: Icons.assignment_outlined,
            color: const Color(0xFF6366F1),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: KpiCard(
            label: 'High Risk',
            value: kpi.rejected.toString(),
            icon: Icons.warning_amber_outlined,
            color: const Color(0xFFEF4444),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: KpiCard(
            label: 'Pending',
            value: kpi.pending.toString(),
            icon: Icons.hourglass_empty_outlined,
            color: const Color(0xFFF59E0B),
          ),
        ),
      ],
    );
  }

  // ── Financial Row ──────────────────────────────────────────────────────────

  Widget _buildFinancialRow(InsuranceKpi kpi) {
    return Row(
      children: [
        Expanded(
          child: _FinancialCard(
            label: 'Premium Collected',
            amount: 'AED ${_formatAmount(kpi.premiumCollected)}',
            icon: Icons.account_balance_wallet_outlined,
            color: const Color(0xFF6366F1),
            trend: '+12%',
            positive: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _FinancialCard(
            label: 'Claims Paid',
            amount: 'AED ${_formatAmount(kpi.claimsPaid)}',
            icon: Icons.payments_outlined,
            color: const Color(0xFFEF4444),
            trend: '+8%',
            positive: false,
          ),
        ),
      ],
    );
  }

  // ── Recent Claims ──────────────────────────────────────────────────────────

  Widget _buildRecentHeader() {
    return Row(
      children: [
        _sectionTitle('Recent Claims'),
        const Spacer(),
        GestureDetector(
          onTap: () {},
          child: const Text(
            'View all',
            style: TextStyle(color: Color(0xFF00D4AA), fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentClaims(List<RecentClaim> claims) {
    return Column(
      children: claims.map((c) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: _ClaimRow(item: c),
      )).toList(),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: -0.3,
      ),
    );
  }

  String _formatAmount(double amount) {
    if (amount >= 1000000) return '${(amount / 1000000).toStringAsFixed(1)}M';
    if (amount >= 1000) return '${(amount / 1000).toStringAsFixed(0)}K';
    return amount.toStringAsFixed(0);
  }
}

// ─── Financial Card ───────────────────────────────────────────────────────────

class _FinancialCard extends StatelessWidget {
  final String label;
  final String amount;
  final IconData icon;
  final Color color;
  final String trend;
  final bool positive;

  const _FinancialCard({
    required this.label,
    required this.amount,
    required this.icon,
    required this.color,
    required this.trend,
    required this.positive,
  });

  @override
  Widget build(BuildContext context) {
    final trendColor = positive ? const Color(0xFF00D4AA) : const Color(0xFFEF4444);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: trendColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  trend,
                  style: TextStyle(color: trendColor, fontSize: 10, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            amount,
            style: const TextStyle(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11),
          ),
        ],
      ),
    );
  }
}

// ─── Claim Row ────────────────────────────────────────────────────────────────

class _ClaimRow extends StatelessWidget {
  final RecentClaim item;
  const _ClaimRow({required this.item});

  Color get _statusColor {
    switch (item.status) {
      case ClaimStatus.approved: return const Color(0xFF00D4AA);
      case ClaimStatus.pending:  return const Color(0xFFF59E0B);
      case ClaimStatus.rejected: return const Color(0xFFEF4444);
    }
  }

  String get _statusLabel {
    switch (item.status) {
      case ClaimStatus.approved: return 'Approved';
      case ClaimStatus.pending:  return 'Pending';
      case ClaimStatus.rejected: return 'Rejected';
    }
  }

  IconData get _typeIcon {
    if (item.type.contains('Motor'))    return Icons.directions_car_outlined;
    if (item.type.contains('Medical'))  return Icons.medical_services_outlined;
    if (item.type.contains('Property')) return Icons.home_outlined;
    return Icons.shield_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: _statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_typeIcon, color: _statusColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.type, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(item.id, style: TextStyle(color: Colors.white.withOpacity(0.35), fontSize: 11)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(item.amount, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  _statusLabel,
                  style: TextStyle(color: _statusColor, fontSize: 10, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
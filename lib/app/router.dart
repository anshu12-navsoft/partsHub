import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Auth
import '../../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/role_screen.dart';

// Insurance
import '../features/insurance/dashboard/presentation/insurance_dashboard_screen.dart';

// Garage
import '../features/garage/dashboard/presentation/garage_dashboard.dart';

// Supplier
import '../features/supplier/dashboard/presentation/supplier_dashboard_screen.dart';

// Shared
import '../../shared/widgets/bottom_nav.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',

    routes: [
      // ================= AUTH =================
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: '/select-role',
        builder: (context, state) => const RoleSelectionScreen(),
      ),

      // ================= INSURANCE =================
      ShellRoute(
        builder: (context, state, child) {
          return AppBottomNav(child: child);
        },
        routes: [
          GoRoute(
            path: '/insurance/dashboard',
            builder: (context, state) =>
               const InsuranceDashboardScreen(),
          ),
        ],
      ),

      // ================= GARAGE =================
      ShellRoute(
        builder: (context, state, child) {
          return AppBottomNav(child: child);
        },
        routes: [
          GoRoute(
            path: '/garage/dashboard',
            builder: (context, state) =>
                const GarageDashboard(),
          ),
        ],
      ),

      // ================= SUPPLIER =================
      ShellRoute(
        builder: (context, state, child) {
          return AppBottomNav(child: child);
        },
        routes: [
          GoRoute(
            path: '/supplier/dashboard',
            builder: (context, state) =>
                const SupplierDashboard(),
          ),
        ],
      ),
    ],
  );
}
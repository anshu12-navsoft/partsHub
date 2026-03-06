import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:partshub/core/constants/user_role.dart';
import 'package:partshub/features/auth/presentation/widgets/role_card.dart';


class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  void _onRoleSelected(BuildContext context, UserRole role) {
    switch (role) {
      case UserRole.garage:
        context.go('/garage/dashboard');
        break;
      case UserRole.supplier:
        context.go('/supplier/dashboard');
        break;
      case UserRole.insurance:
        context.go('/insurance/dashboard');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Your Role"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Continue as",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            RoleCard(
              title: "Garage",
              subtitle: "Submit repair quotations & invoices",
              icon: Icons.car_repair,
              color: Colors.orange,
              onTap: () =>
                  _onRoleSelected(context, UserRole.garage),
            ),

            const SizedBox(height: 16),

            RoleCard(
              title: "Supplier",
              subtitle: "Provide spare parts & pricing",
              icon: Icons.inventory_2,
              color: Colors.green,
              onTap: () =>
                  _onRoleSelected(context, UserRole.supplier),
            ),

            const SizedBox(height: 16),

            RoleCard(
              title: "Insurance",
              subtitle: "Evaluate claims with AI insights",
              icon: Icons.shield,
              color: Colors.blue,
              onTap: () =>
                  _onRoleSelected(context, UserRole.insurance),
            ),
          ],
        ),
      ),
    );
  }
}
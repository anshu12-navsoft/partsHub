import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // ================= HEADER =================
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
              ),
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40, color: Colors.blue),
            ),
            accountName: const Text(
              "Anshu Singh",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: const Text("anshu@email.com"),
          ),

          // ================= MENU ITEMS =================
          _drawerItem(
            context,
            icon: Icons.home_outlined,
            title: "Home",
            route: '/home',
          ),

          _drawerItem(
            context,
            icon: Icons.shopping_bag_outlined,
            title: "Orders",
            route: '/orders',
          ),

          _drawerItem(
            context,
            icon: Icons.person_outline,
            title: "Profile",
            route: '/profile',
          ),

          _drawerItem(
            context,
            icon: Icons.settings_outlined,
            title: "Settings",
            route: '/settings',
          ),

          const Spacer(),

          const Divider(),

          // ================= LOGOUT =================
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              "Logout",
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              Navigator.pop(context); // close drawer
              context.go('/login');
            },
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context); // close drawer
        context.go(route);
      },
    );
  }
}
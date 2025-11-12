import 'package:flutter/material.dart';
import 'package:test_app/config/routes.dart';

class AdminSidebar extends StatelessWidget {
  const AdminSidebar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: const Text(
              'Admin Panel',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _buildDrawerItem(
            context,
            icon: Icons.dashboard_rounded,
            title: 'Dashboard',
            route: AppRoutes.adminDashboard,
            currentRoute: currentRoute,
          ),
          _buildDrawerItem(
            context,
            icon: Icons.shopping_bag_rounded,
            title: 'Orders',
            route: AppRoutes.adminOrders,
            currentRoute: currentRoute,
          ),
          const Divider(height: 30, thickness: 1),
          ListTile(
            leading: const Icon(Icons.store_rounded),
            title: const Text('Return to Store'),
            onTap: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.home,
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
    required String? currentRoute,
  }) {
    final isSelected = currentRoute == route;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Theme.of(context).colorScheme.primary : null,
        ),
      ),
      tileColor: isSelected ? Theme.of(context).colorScheme.primary.withOpacity(0.1) : null,
      onTap: () {
        if (!isSelected) {
          Navigator.of(context).pushNamed(route);
        } else {
          Navigator.of(context).pop(); // Close the drawer if already on the page
        }
      },
    );
  }
}

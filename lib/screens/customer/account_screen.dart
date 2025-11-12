import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/routes.dart';
import '../../config/theme.dart';
import '../../providers/user_provider.dart';
import '../../utils/formatters.dart';
import '../../widgets/responsive_layout.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      currentIndex: 4,
      child: Scaffold(
        body: Consumer<UserProvider>(
          builder: (context, userProvider, _) {
            final user = userProvider.currentUser;

            if (user == null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 64,
                      color: AppTheme.textLight,
                    ),
                    SizedBoxes.h16,
                    const Text('Please log in to continue'),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              child: Column(
                children: [
                  // Profile Header
                  Container(
                    padding: AppSpacing.p16,
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                        height: 80,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.primaryColor,
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                      SizedBoxes.h16,
                      Text(
                        user.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        user.email,
                        style: const TextStyle(
                          color: AppTheme.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBoxes.h24,
                Padding(
                  padding: AppSpacing.h16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Personal Information
                      Text(
                        'Personal Information',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      _buildInfoCard(
                        icon: Icons.person,
                        label: 'Name',
                        value: user.name,
                      ),
                      SizedBoxes.h8,
                      _buildInfoCard(
                        icon: Icons.email,
                        label: 'Email',
                        value: user.email,
                      ),
                      SizedBoxes.h24,
                      // Addresses
                      Text(
                        'Addresses',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      if (user.addresses.isEmpty)
                        const Text(
                          'No addresses saved',
                          style: TextStyle(color: AppTheme.textLight),
                        )
                      else
                        ...user.addresses.asMap().entries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: Decorations.cardDecoration,
                              child: Row(
                                children: [
                                  const Icon(Icons.location_on,
                                      color: AppTheme.primaryColor),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      entry.value,
                                      style: const TextStyle(
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      SizedBoxes.h24,
                      // Account Actions
                      Text(
                        'Account',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        onPressed: () =>
                            Navigator.pushNamed(context, AppRoutes.orderHistory),
                        icon: const Icon(Icons.history),
                        label: const Text('View Order History'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                      ),
                      SizedBoxes.h8,
                      ElevatedButton.icon(
                        onPressed: () {
                          // Handle edit profile
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text('Edit Profile'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                      ),
                      SizedBoxes.h8,
                      ElevatedButton.icon(
                        onPressed: () {
                          // Handle settings
                        },
                        icon: const Icon(Icons.settings),
                        label: const Text('Settings'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                        ),
                      ),
                      SizedBoxes.h24,
                    ],
                  ),
                ),
              ],
            ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: Decorations.cardDecoration,
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryColor),
          SizedBoxes.w16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textLight,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

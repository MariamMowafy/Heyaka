import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../config/routes.dart';

class TopNavBar extends StatelessWidget implements PreferredSizeWidget {
  final int currentIndex;

  const TopNavBar({
    Key? key,
    required this.currentIndex,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      shadowColor: Colors.grey.withOpacity(0.2),
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(
              color: Colors.grey[200]!,
              width: 1,
            ),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 24,
              vertical: 8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo/Brand
                Expanded(
                  flex: 1,
                  child: Text(
                    'Heyaka Stitchery',
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                      fontFamily: 'MalibuModern',
                    ),
                  ),
                ),

                // Navigation Links (hide on mobile, show on web)
                if (!isMobile)
                  Expanded(
                    flex: 3,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _NavLink(
                          label: 'Home',
                          isActive: currentIndex == 0,
                          onTap: () {
                            if (currentIndex != 0) {
                              Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                            }
                          },
                        ),
                        SizedBox(width: isMobile ? 12 : 24),
                        _NavLink(
                          label: 'Shop',
                          isActive: currentIndex == 1,
                          onTap: () {
                            if (currentIndex != 1) {
                              Navigator.of(context).pushReplacementNamed(AppRoutes.productList);
                            }
                          },
                        ),
                        SizedBox(width: isMobile ? 12 : 24),
                        _NavLink(
                          label: 'Search',
                          isActive: currentIndex == 2,
                          onTap: () {
                            if (currentIndex != 2) {
                              Navigator.of(context).pushReplacementNamed(AppRoutes.search);
                            }
                          },
                        ),
                        SizedBox(width: isMobile ? 12 : 24),
                        _NavLink(
                          label: 'Wishlist',
                          isActive: currentIndex == 3,
                          onTap: () {
                            if (currentIndex != 3) {
                              Navigator.of(context).pushReplacementNamed(AppRoutes.wishlist);
                            }
                          },
                        ),
                        SizedBox(width: isMobile ? 12 : 24),
                        _NavLink(
                          label: 'Orders',
                          isActive: currentIndex == 4,
                          onTap: () {
                            if (currentIndex != 4) {
                              Navigator.of(context).pushReplacementNamed(AppRoutes.orderHistory);
                            }
                          },
                        ),
                      ],
                    ),
                  ),

                // Right side actions
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _ActionButton(
                        icon: Icons.shopping_cart_outlined,
                        label: 'Cart',
                        onTap: () {
                          Navigator.of(context).pushReplacementNamed(AppRoutes.cart);
                        },
                      ),
                      SizedBox(width: isMobile ? 8 : 16),
                      _ActionButton(
                        icon: Icons.person_outline,
                        label: 'Account',
                        onTap: () {
                          Navigator.of(context).pushReplacementNamed(AppRoutes.account);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              color: isActive ? AppTheme.primaryColor : AppTheme.textLight,
            ),
          ),
          if (isActive)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 3,
              width: 30,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(1.5),
              ),
            ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: AppTheme.primaryColor,
            size: isMobile ? 20 : 24,
          ),
          if (!isMobile)
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textLight,
              ),
            ),
        ],
      ),
    );
  }
}

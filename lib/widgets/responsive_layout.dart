import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../config/routes.dart';
import '../providers/cart_provider.dart';
import '../providers/ui_provider.dart'; // Must be created and registered in main.dart

// --- ResponsiveLayout Class ---

class ResponsiveLayout extends StatefulWidget {
  final Widget child;
  final int currentIndex;

  const ResponsiveLayout({
    Key? key,
    required this.child,
    required this.currentIndex,
  }) : super(key: key);

  @override
  State<ResponsiveLayout> createState() => _ResponsiveLayoutState();
}

class _ResponsiveLayoutState extends State<ResponsiveLayout> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.currentIndex;
  }

  @override
  void didUpdateWidget(ResponsiveLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _selectedIndex = widget.currentIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    const storeName = 'Heyaka Stitchery';
    
    // Access the persistent state and methods from the provider
    final uiProvider = Provider.of<UiProvider>(context);
    final isCollapsed = uiProvider.isCollapsed;

    if (isMobile) {
      return Scaffold(
        drawer: Drawer(
          width: MediaQuery.of(context).size.width,
          child: _SideNavBar(
            currentIndex: _selectedIndex,
            isMobile: true,
            isCollapsed: false,
            onToggle: () {}, 
          ),
        ),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          leading: Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: AppTheme.primaryColor),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          title: const Text(
            storeName,
            style: TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 24,
              fontFamily: 'MalibuModern',
            ),
          ),
          actions: [
            _CartIcon(context),
          ],
        ),
        body: widget.child,
      );
    } else {
      // MAX SCREEN (Desktop)
      return Scaffold(
        body: Row(
          children: [
            // Conditionally display the sidebar (FULLY hidden when collapsed)
            if (!isCollapsed)
              _SideNavBar(
                currentIndex: _selectedIndex,
                isMobile: false,
                isCollapsed: isCollapsed,
                onToggle: uiProvider.toggleCollapse,
              ),
              
            // Add a tiny placeholder when collapsed to guarantee full main content expansion
            if (isCollapsed) 
              const SizedBox(width: 0.1), 
              
            Expanded( 
              child: Column(
                children: [
                  // Top bar with centered title on desktop
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey[200]!,
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Hamburger icon to toggle the sidebar
                        IconButton(
                          icon: const Icon(
                            Icons.menu,
                            color: AppTheme.primaryColor,
                            size: 24,
                          ),
                          onPressed: uiProvider.toggleCollapse,
                        ),
                        
                        // Center Title
                        const Text(
                          storeName,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                            fontFamily: 'MalibuModern',
                          ),
                        ),
                        
                        // Right side (Cart Icon)
                        _CartIcon(context),
                      ],
                    ),
                  ),
                  Expanded(child: widget.child),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }

  // Extracted Cart Icon Widget
  Widget _CartIcon(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.cart),
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(
              Icons.shopping_bag_outlined,
              color: AppTheme.primaryColor,
              size: 28,
            ),
            Positioned(
              top: -8,
              right: -8,
              child: Consumer<CartProvider>(
                builder: (context, cartProvider, _) {
                  final itemCount = cartProvider.cart.length;
                  return itemCount > 0
                      ? Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppTheme.primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            itemCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------

// --- Collapsible SideNavBar ---

class _SideNavBar extends StatelessWidget {
  final int currentIndex;
  final bool isMobile;
  final bool isCollapsed;
  final VoidCallback onToggle;

  const _SideNavBar({
    required this.currentIndex,
    required this.isMobile,
    required this.isCollapsed,
    required this.onToggle,
  });

  static const double fullWidth = 280.0;

  void _closeDrawer(BuildContext context) {
    if (isMobile) {
      Navigator.of(context).pop();
    }
  }

  // Helper method to execute navigation and collapse the sidebar afterward
  void _navigateAndCollapse(BuildContext context, VoidCallback navigationAction) {
    final uiProvider = Provider.of<UiProvider>(context, listen: false);
    
    // Close mobile drawer if necessary
    _closeDrawer(context); 
    
    // Execute the navigation action
    navigationAction();
    
    // Collapse the sidebar after navigation completes
    if (!isMobile) {
      uiProvider.collapse(); // <-- COLLAPSE CALL AFTER NAVIGATION
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = isMobile 
        ? MediaQuery.of(context).size.width 
        : fullWidth;

    return Container(
      width: width,
      child: Container(
        width: width,
        color: Colors.white,
        child: Column(
          children: [
            // Logo / Header
            Container(
              padding: isCollapsed 
                ? const EdgeInsets.symmetric(vertical: 20, horizontal: 8) 
                : const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey[200]!,
                    width: 1,
                  ),
                ),
              ),
              child: isMobile
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Menu',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: AppTheme.primaryColor),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    )
                  : (isCollapsed
                      ? const SizedBox.shrink() // Show nothing when collapsed
                      : const Text(
                          '',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        )),
            ),

            // Navigation items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _SideNavItem(icon: Icons.home_outlined, label: 'Home', isActive: currentIndex == 0, isCollapsed: isCollapsed, onTap: () => _navigateAndCollapse(context, () {
                    if (currentIndex != 0) {
                      Navigator.of(context).pushNamed(AppRoutes.home);
                    }
                  })),
                  _SideNavItem(icon: Icons.shopping_bag_outlined, label: 'Shop', isActive: currentIndex == 1, isCollapsed: isCollapsed, onTap: () => _navigateAndCollapse(context, () {
                    Navigator.of(context).pushNamed(AppRoutes.productList);
                  })),
                  _SideNavItem(icon: Icons.search_outlined, label: 'Search', isActive: currentIndex == 2, isCollapsed: isCollapsed, onTap: () => _navigateAndCollapse(context, () {
                    Navigator.of(context).pushNamed(AppRoutes.search);
                  })),
                  _SideNavItem(icon: Icons.favorite_outline, label: 'Wishlist', isActive: currentIndex == 3, isCollapsed: isCollapsed, onTap: () => _navigateAndCollapse(context, () {
                    Navigator.of(context).pushNamed(AppRoutes.wishlist);
                  })),
                  _SideNavItem(icon: Icons.receipt_long_outlined, label: 'Orders', isActive: currentIndex == 4, isCollapsed: isCollapsed, onTap: () => _navigateAndCollapse(context, () {
                    Navigator.of(context).pushNamed(AppRoutes.orderHistory);
                  })),
                ],
              ),
            ),

                        // Bottom items 
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey[200]!, width: 1),
                ),
              ),
              child: Column(
                children: [
                  _SideNavItem(icon: Icons.shopping_cart_outlined, label: 'Cart', isActive: false, isCollapsed: isCollapsed, onTap: () => _navigateAndCollapse(context, () {
                    Navigator.of(context).pushNamed(AppRoutes.cart);
                  })),
                  
                  _SideNavItem(icon: Icons.admin_panel_settings, label: 'Admin', isActive: false, isCollapsed: isCollapsed, onTap: () => _navigateAndCollapse(context, () {
                    Navigator.of(context).pushNamed(AppRoutes.adminLogin);
                  })),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------

// --- Side Nav Item ---

class _SideNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final bool isCollapsed;

  const _SideNavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.isCollapsed,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppTheme.primaryColor : AppTheme.textDark;

    return Container(
      color: isActive ? const Color(0xFFF5F5F5) : Colors.transparent,
      child: Tooltip(
        message: isCollapsed ? label : '',
        child: ListTile(
          onTap: onTap,
          contentPadding: isCollapsed 
              ? const EdgeInsets.symmetric(horizontal: 0, vertical: 8) 
              : const EdgeInsets.symmetric(horizontal: 16),
          
          // Hide icon when collapsed
          leading: isCollapsed 
            ? null 
            : Icon(icon, color: color),
          
          // Hide text when collapsed
          title: isCollapsed
              ? const SizedBox.shrink() 
              : Text(
                  label,
                  style: TextStyle(
                    fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                    color: color,
                  ),
                ),
          
          // Hide trailing when collapsed
          trailing: isCollapsed
              ? null
              : isActive
                  ? Container(
                      width: 4,
                      color: AppTheme.primaryColor,
                    )
                  : null,
        ),
      ),
    );
  }
}
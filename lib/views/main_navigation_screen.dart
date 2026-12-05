import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/di/app_scope.dart';
import 'cart/cart_screen.dart';
import 'catalog/catalog_screen.dart';
import 'favorites/favorites_screen.dart';
import 'home/home_screen.dart';
import 'profile/profile_screen.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deps = AppScope.of(context);
    final cartVm = deps.cartViewModel;

    final screens = [
      HomeScreen(onTabChange: deps.goToTab),
      const CatalogScreen(),
      const FavoritesScreen(),
      const CartScreen(),
      const ProfileScreen(),
    ];

    return ListenableBuilder(
      listenable: Listenable.merge([deps.currentTabIndex, cartVm]),
      builder: (context, _) {
        final currentIndex = deps.currentTabIndex.value;
        return Scaffold(
          body: IndexedStack(index: currentIndex, children: screens),
          bottomNavigationBar: _buildBottomNav(
            currentIndex: currentIndex,
            cartCount: cartVm.totalCount,
            onTabChange: deps.goToTab,
          ),
        );
      },
    );
  }

  Widget _buildBottomNav({
    required int currentIndex,
    required int cartCount,
    required ValueChanged<int> onTabChange,
  }) {
    return NavigationBarTheme(
      data: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primarySoft,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? AppColors.primary : AppColors.textSecondary,
            size: 22,
          );
        }),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTabChange,
        height: 68,
        elevation: 0,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          const NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Katalog',
          ),
          const NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorit',
          ),
          NavigationDestination(
            icon: _CartBadgeIcon(count: cartCount, isSelected: false),
            selectedIcon: _CartBadgeIcon(count: cartCount, isSelected: true),
            label: 'Keranjang',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class _CartBadgeIcon extends StatelessWidget {
  final int count;
  final bool isSelected;

  const _CartBadgeIcon({required this.count, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: count > 0,
      backgroundColor: AppColors.primary,
      label: Text('$count', style: const TextStyle(color: Colors.white)),
      child: Icon(
        isSelected ? Icons.shopping_bag : Icons.shopping_bag_outlined,
      ),
    );
  }
}

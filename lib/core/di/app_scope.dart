import 'package:flutter/material.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/product_repository.dart';
import '../../viewmodels/auth_view_model.dart';
import '../../viewmodels/cart_view_model.dart';
import '../../viewmodels/catalog_view_model.dart';
import '../../viewmodels/favorites_view_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

/// Dependency & shared ViewModel container exposed via InheritedWidget.
class AppDependencies {
  final ProductRepository productRepository;
  final AuthViewModel authViewModel;
  final CatalogViewModel catalogViewModel;
  final CartViewModel cartViewModel;
  final FavoritesViewModel favoritesViewModel;
  final ValueNotifier<int> currentTabIndex = ValueNotifier<int>(0);

  AppDependencies({
    ProductRepository? productRepository,
    AuthViewModel? authViewModel,
    CatalogViewModel? catalogViewModel,
    CartViewModel? cartViewModel,
    FavoritesViewModel? favoritesViewModel,
  })  : productRepository = productRepository ??
            ProductRepository(
              apiService: ApiService(),
              storageService: StorageService(),
            ),
        authViewModel = authViewModel ??
            AuthViewModel(
              authRepository: AuthRepository(
                apiService: ApiService(),
                storageService: StorageService(),
              ),
            ),
        catalogViewModel = catalogViewModel ??
            CatalogViewModel(
              productRepository: productRepository ??
                  ProductRepository(
                    apiService: ApiService(),
                    storageService: StorageService(),
                  ),
            ),
        cartViewModel = cartViewModel ?? CartViewModel(),
        favoritesViewModel = favoritesViewModel ??
            FavoritesViewModel(
              productRepository: productRepository ??
                  ProductRepository(
                    apiService: ApiService(),
                    storageService: StorageService(),
                  ),
            );

  void goToTab(int index) {
    currentTabIndex.value = index;
    if (index == 2) {
      favoritesViewModel.loadFavoriteProducts();
    }
  }

  void dispose() {
    authViewModel.dispose();
    catalogViewModel.dispose();
    cartViewModel.dispose();
    favoritesViewModel.dispose();
    currentTabIndex.dispose();
  }
}

class AppScope extends InheritedWidget {
  final AppDependencies dependencies;

  const AppScope({
    super.key,
    required this.dependencies,
    required super.child,
  });

  static AppDependencies of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'No AppScope found in widget tree');
    return scope!.dependencies;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      dependencies != oldWidget.dependencies;
}

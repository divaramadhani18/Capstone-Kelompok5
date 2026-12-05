import '../../data/repositories/product_repository.dart';
import '../../models/product_model.dart';
import 'base_view_model.dart';

/// ViewModel managing user favorite (wishlist) products.
class FavoritesViewModel extends BaseViewModel {
  final ProductRepository _productRepository;

  FavoritesViewModel({ProductRepository? productRepository})
      : _productRepository = productRepository ?? ProductRepository();

  final Set<String> _favoriteIds = {};
  List<ProductModel> _favoriteProducts = [];

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  List<ProductModel> get favoriteProducts => List.unmodifiable(_favoriteProducts);
  bool get isEmpty => _favoriteIds.isEmpty;

  bool isFavorite(String productId) => _favoriteIds.contains(productId);

  void toggleFavorite(String productId) {
    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
      _favoriteProducts.removeWhere((p) => p.id == productId);
    } else {
      _favoriteIds.add(productId);
    }
    safeNotifyListeners();
  }

  Future<void> loadFavoriteProducts() async {
    if (_favoriteIds.isEmpty) {
      _favoriteProducts = [];
      safeNotifyListeners();
      return;
    }

    clearError();
    setLoading(true);
    try {
      final allProducts = await _productRepository.getProducts();
      _favoriteProducts = allProducts
          .where((p) => _favoriteIds.contains(p.id))
          .toList();
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      setLoading(false);
    }
  }

  void clearFavorites() {
    _favoriteIds.clear();
    _favoriteProducts = [];
    safeNotifyListeners();
  }
}

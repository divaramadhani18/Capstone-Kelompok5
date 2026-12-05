import '../../models/cart_item_model.dart';
import '../../models/product_model.dart';
import 'base_view_model.dart';

/// ViewModel managing shopping cart items, quantities, totals, and merchandise bonus progress.
class CartViewModel extends BaseViewModel {
  final List<CartItemModel> _items = [];

  List<CartItemModel> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int get totalCount => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get bonusProgress => (totalCount / 5).clamp(0.0, 1.0);

  String get bonusStatusLabel {
    if (totalCount >= 5) return 'Tote Bag Ruang Cerita';
    if (totalCount >= 3) return 'Bookmark Eksklusif';
    return 'Belum terbuka';
  }

  String get bonusHintText {
    if (totalCount >= 5) {
      return 'Selamat! Bonus Tote Bag Ruang Cerita terbuka';
    }
    if (totalCount >= 3) {
      return 'Bookmark terbuka! Tambah ${5 - totalCount} buku lagi untuk Tote Bag';
    }
    return 'Tambah ${3 - totalCount} buku lagi untuk dapat Bookmark';
  }

  void addToCart(ProductModel product, {int quantity = 1}) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _items[index].quantity += quantity;
    } else {
      _items.add(CartItemModel(product: product, quantity: quantity));
    }
    safeNotifyListeners();
  }

  void removeFromCart(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    safeNotifyListeners();
  }

  void updateQuantity(String productId, int newQuantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index < 0) return;

    if (newQuantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index].quantity = newQuantity;
    }
    safeNotifyListeners();
  }

  void clearCart() {
    _items.clear();
    safeNotifyListeners();
  }

  void checkout() {
    clearCart();
  }
}

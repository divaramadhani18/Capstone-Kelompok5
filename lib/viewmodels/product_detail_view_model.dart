import '../../models/product_model.dart';
import 'base_view_model.dart';

/// ViewModel for Product Detail screen (quantity selection).
class ProductDetailViewModel extends BaseViewModel {
  final ProductModel product;
  int _quantity = 1;

  ProductDetailViewModel({required this.product});

  int get quantity => _quantity;
  bool get canDecrement => _quantity > 1;
  bool get canIncrement => _quantity < product.stock;

  void incrementQuantity() {
    if (canIncrement) {
      _quantity++;
      safeNotifyListeners();
    }
  }

  void decrementQuantity() {
    if (canDecrement) {
      _quantity--;
      safeNotifyListeners();
    }
  }
}

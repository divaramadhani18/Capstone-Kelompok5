import '../../data/repositories/product_repository.dart';
import '../../models/product_model.dart';
import 'base_view_model.dart';

/// ViewModel for the Home screen (Rilis Terbaru & Pilihan Pembaca).
class HomeViewModel extends BaseViewModel {
  final ProductRepository _productRepository;

  HomeViewModel({ProductRepository? productRepository})
      : _productRepository = productRepository ?? ProductRepository();

  List<ProductModel> _latestBooks = [];
  List<ProductModel> _readerPicks = [];
  String _selectedQuickFilter = 'Novel Fiksi';

  List<ProductModel> get latestBooks => List.unmodifiable(_latestBooks);
  List<ProductModel> get readerPicks => List.unmodifiable(_readerPicks);
  String get selectedQuickFilter => _selectedQuickFilter;

  Future<void> loadHomeData() async {
    clearError();
    setLoading(true);
    try {
      final allBooks = await _productRepository.getProducts();
      _latestBooks = allBooks.take(3).toList();
      _readerPicks = allBooks;
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      setLoading(false);
    }
  }

  void selectQuickFilter(String label) {
    _selectedQuickFilter = label;
    safeNotifyListeners();
  }
}

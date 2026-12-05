import '../../data/repositories/product_repository.dart';
import '../../models/product_model.dart';
import 'base_view_model.dart';

/// ViewModel for the Katalog Fiksi screen (search, type filter, genre filter, sort).
class CatalogViewModel extends BaseViewModel {
  final ProductRepository _productRepository;

  CatalogViewModel({
    ProductRepository? productRepository,
    String? initialBookType,
    String? initialGenre,
    String? initialSearch,
  })  : _productRepository = productRepository ?? ProductRepository(),
        _selectedBookType = initialBookType ?? 'Semua',
        _selectedGenre = initialGenre ?? 'Semua',
        _searchQuery = initialSearch ?? '';

  List<ProductModel> _products = [];
  String _selectedBookType;
  String _selectedGenre;
  String _searchQuery;
  String _sortBy = 'Terbaru';

  List<ProductModel> get products => List.unmodifiable(_products);
  List<String> get bookTypes => _productRepository.getBookTypes();
  List<String> get genres => _productRepository.getGenres();
  List<String> get sortOptions => _productRepository.getSortOptions();

  String get selectedBookType => _selectedBookType;
  String get selectedGenre => _selectedGenre;
  String get searchQuery => _searchQuery;
  String get sortBy => _sortBy;

  int get activeFilterCount {
    int count = 0;
    if (_selectedBookType != 'Semua') count++;
    if (_selectedGenre != 'Semua') count++;
    return count;
  }

  Future<void> loadProducts() async {
    clearError();
    setLoading(true);
    try {
      _products = await _productRepository.getProducts(
        query: _searchQuery,
        bookType: _selectedBookType,
        genre: _selectedGenre,
        sortBy: _sortBy,
      );
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
    } finally {
      setLoading(false);
    }
  }

  void selectBookType(String type) {
    if (_selectedBookType == type) return;
    _selectedBookType = type;
    loadProducts();
  }

  void selectGenre(String genre) {
    if (_selectedGenre == genre) return;
    _selectedGenre = genre;
    loadProducts();
  }

  void applyFilters({required String bookType, required String genre}) {
    _selectedBookType = bookType;
    _selectedGenre = genre;
    loadProducts();
  }

  void resetFilters() {
    _selectedBookType = 'Semua';
    _selectedGenre = 'Semua';
    loadProducts();
  }

  void selectSort(String sort) {
    if (_sortBy == sort) return;
    _sortBy = sort;
    loadProducts();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    loadProducts();
  }

  void clearSearch() {
    if (_searchQuery.isEmpty) return;
    _searchQuery = '';
    loadProducts();
  }
}

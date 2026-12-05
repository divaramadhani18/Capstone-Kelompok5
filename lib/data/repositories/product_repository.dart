import '../../core/constants/api_endpoints.dart';
import '../../core/services/api_service.dart';
import '../../core/services/storage_service.dart';
import '../../models/product_model.dart';

/// Repository responsible for fetching, filtering, and sorting book catalog data.
class ProductRepository {
  final ApiService _apiService;
  final StorageService _storageService;

  ProductRepository({
    ApiService? apiService,
    StorageService? storageService,
  })  : _apiService = apiService ?? ApiService(),
        _storageService = storageService ?? StorageService();

  static final List<ProductModel> _mockBooks = [
    ProductModel(
      id: '1',
      name: 'Senja di Pelabuhan Jakarta',
      author: 'Nadia Larasati',
      description:
          'Kisah pertemuan dua insan di dermaga tua Jakarta yang mempertanyakan arti pulang, kenangan, dan keberanian untuk memulai kembali.',
      price: 98000,
      bookType: 'Novel',
      genre: 'Romance',
      imageUrl: '',
      rating: 4.9,
      stock: 18,
    ),
    ProductModel(
      id: '2',
      name: 'Kronik Bintang Terakhir',
      author: 'Raka Pradipta',
      description:
          'Petualangan epik penjaga langit terakhir yang harus menyatukan tiga pecahan rasi bintang sebelum gerhana abadi tiba.',
      price: 125000,
      bookType: 'Novel',
      genre: 'Fantasy',
      imageUrl: '',
      rating: 4.8,
      stock: 12,
    ),
    ProductModel(
      id: '3',
      name: 'Jejak Hujan di Kota Tua',
      author: 'Damar Kusuma',
      description:
          'Catatan harian seorang arsiparis yang menemukan teka-teki hilangnya surat-surat bersejarah di balik hujan deras Kota Tua.',
      price: 112000,
      bookType: 'Novel',
      genre: 'Mystery',
      imageUrl: '',
      rating: 4.7,
      stock: 9,
    ),
    ProductModel(
      id: '4',
      name: 'Komik Neko: Kafe Sudut Jalan',
      author: 'Sora & Miko',
      description:
          'Kumpulan cerita hangat penuh humor tentang seekor kucing oranye yang diam-diam menjadi pendengar setia para pengunjung kafe.',
      price: 75000,
      bookType: 'Komik',
      genre: 'Slice of Life',
      imageUrl: '',
      rating: 4.9,
      stock: 24,
    ),
    ProductModel(
      id: '5',
      name: 'Pedang Fajar Nusantara',
      author: 'Arya Wijaya',
      description:
          'Komik aksi kolosal tentang pendekar muda yang menempuh perjalanan melintasi kepulauan demi menjaga pusaka leluhur.',
      price: 85000,
      bookType: 'Komik',
      genre: 'Action',
      imageUrl: '',
      rating: 4.8,
      stock: 15,
    ),
    ProductModel(
      id: '6',
      name: 'Bisikan di Balik Villa',
      author: 'Tari Mahendra',
      description:
          'Liburan akhir pekan di sebuah villa pegunungan berubah mencekam saat satu per satu rahasia lama penghuninya mulai terungkap.',
      price: 108000,
      bookType: 'Novel',
      genre: 'Thriller',
      imageUrl: '',
      rating: 4.6,
      stock: 6,
    ),
  ];

  Future<List<ProductModel>> getProducts({
    String? query,
    String? bookType,
    String? genre,
    String sortBy = 'Terbaru',
  }) async {
    List<ProductModel> list;

    if (ApiEndpoints.useMockData) {
      await Future.delayed(const Duration(milliseconds: 250));
      list = _filterLocal(
        _mockBooks,
        query: query,
        bookType: bookType,
        genre: genre,
      );
    } else {
      final token = await _storageService.getToken();
      final data = await _apiService.get(
        ApiEndpoints.products,
        queryParameters: {
          if (query != null && query.trim().isNotEmpty) 'search': query.trim(),
          if (bookType != null && bookType.isNotEmpty && bookType != 'Semua')
            'type': bookType,
          if (genre != null && genre.isNotEmpty && genre != 'Semua')
            'genre': genre,
        },
        token: token,
      );

      final List rawList =
          data is List ? data : (data['data'] ?? data['products'] ?? []);
      list = rawList.map((item) => ProductModel.fromJson(item)).toList();
    }

    return _sortList(list, sortBy);
  }

  List<String> getBookTypes() => const ['Semua', 'Novel', 'Komik'];

  List<String> getGenres() => const [
        'Semua',
        'Romance',
        'Fantasy',
        'Mystery',
        'Thriller',
        'Action',
        'Horror',
        'Slice of Life',
        'Comedy',
      ];

  List<String> getSortOptions() => const [
        'Terbaru',
        'Harga Terendah',
        'Harga Tertinggi',
      ];

  List<ProductModel> _filterLocal(
    List<ProductModel> source, {
    String? query,
    String? bookType,
    String? genre,
  }) {
    var list = List<ProductModel>.from(source);

    if (bookType != null && bookType.isNotEmpty && bookType != 'Semua') {
      list = list
          .where((p) => p.bookType.toLowerCase() == bookType.toLowerCase())
          .toList();
    }

    if (genre != null && genre.isNotEmpty && genre != 'Semua') {
      list = list
          .where((p) => p.genre.toLowerCase() == genre.toLowerCase())
          .toList();
    }

    if (query != null && query.trim().isNotEmpty) {
      final q = query.trim().toLowerCase();
      list = list
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              p.author.toLowerCase().contains(q) ||
              p.genre.toLowerCase().contains(q))
          .toList();
    }

    return list;
  }

  List<ProductModel> _sortList(List<ProductModel> list, String sortBy) {
    final sorted = List<ProductModel>.from(list);
    if (sortBy == 'Harga Terendah') {
      sorted.sort((a, b) => a.price.compareTo(b.price));
    } else if (sortBy == 'Harga Tertinggi') {
      sorted.sort((a, b) => b.price.compareTo(a.price));
    }
    return sorted;
  }
}

class ProductModel {
  final String id;
  final String name;
  final String author;
  final String description;
  final double price;
  final String bookType; // Novel / Komik
  final String genre; // Romance, Fantasy, Mystery, etc.
  final String imageUrl;
  final double rating;
  final int stock;

  ProductModel({
    required this.id,
    required this.name,
    this.author = 'Penulis Ruang Cerita',
    required this.description,
    required this.price,
    this.bookType = 'Novel',
    required this.genre,
    required this.imageUrl,
    this.rating = 4.8,
    this.stock = 10,
  });

  // Alias agar kompatibel jika ada kode lama yang memanggil product.category
  String get category => genre;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      name: json['name'] ?? json['title'] ?? '',
      author: json['author'] ?? 'Penulis Ruang Cerita',
      description: json['description'] ?? '',
      price: (json['price'] is num) ? (json['price'] as num).toDouble() : 0.0,
      bookType: json['bookType'] ?? json['type'] ?? 'Novel',
      genre: json['genre'] ?? json['category'] ?? 'Fiksi',
      imageUrl: json['imageUrl'] ?? json['image'] ?? '',
      rating: (json['rating'] is num) ? (json['rating'] as num).toDouble() : 4.8,
      stock: (json['stock'] is num) ? (json['stock'] as num).toInt() : 10,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'author': author,
      'description': description,
      'price': price,
      'bookType': bookType,
      'genre': genre,
      'imageUrl': imageUrl,
      'rating': rating,
      'stock': stock,
    };
  }
}

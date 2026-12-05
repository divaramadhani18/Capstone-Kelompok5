# Metro Institute Season 2 - Capstone Project Mobile App
## Digital Product Catalog & E-Commerce Platform (MVVM Architecture)

Aplikasi Mobile e-commerce berbasis **Flutter & Dart** yang dikembangkan sesuai dengan panduan dan silabus **Metro Institute Season 2 Capstone Project**, disusun dengan arsitektur **MVVM (Model - View - ViewModel)**.

---

### 🏗️ Arsitektur MVVM

- **Model & Data Layer (`models/`, `data/repositories/`, `core/services/`)**:
  - `models/`: Entitas data murni (`UserModel`, `ProductModel`, `CartItemModel`).
  - `core/services/`: Layanan teknis murni (`ApiService` untuk HTTP client, `StorageService` untuk `SharedPreferences`).
  - `data/repositories/`: Abstraksi sumber data (`AuthRepository`, `ProductRepository`) yang mengoordinasikan REST API, mock data fallback, dan persistensi sesi.
- **ViewModel Layer (`viewmodels/`)**:
  - `BaseViewModel`: Pengelola state `isLoading`, `errorMessage`, dan `safeNotifyListeners()`.
  - `AuthViewModel`, `HomeViewModel`, `CatalogViewModel`, `ProductDetailViewModel`, `CartViewModel`, `FavoritesViewModel`: Mengelola seluruh logika bisnis, state tampilan, serta aksi pengguna tanpa ketergantungan ke UI widget.
- **View Layer (`views/`)**:
  - Widget UI murni yang hanya mengamati perubahan ViewModel melalui `ListenableBuilder` dan meneruskan interaksi pengguna ke ViewModel.
  - Komponen bersama diekstrak ke `views/widgets/` (seperti `ProductCard`).

---

### 📂 Struktur Direktori Proyek

```
lib/
├── main.dart                          # Entry point & inisialisasi AppScope
├── core/
│   ├── constants/
│   │   ├── api_endpoints.dart         # Base URL & endpoint REST API backend
│   │   └── app_colors.dart            # Palet warna konsisten
│   ├── di/
│   │   └── app_scope.dart             # InheritedWidget container untuk shared ViewModels & Repositories
│   ├── services/
│   │   ├── api_service.dart           # Layanan HTTP client murni
│   │   └── storage_service.dart       # Penyimpanan token JWT & sesi pengguna
│   └── utils/
│       └── currency_formatter.dart    # Formatter mata uang Rupiah
├── data/
│   └── repositories/
│       ├── auth_repository.dart       # Abstraksi data autentikasi & sesi lokal
│       └── product_repository.dart    # Abstraksi data produk & filter katalog
├── models/
│   ├── user_model.dart
│   ├── product_model.dart
│   └── cart_item_model.dart
├── viewmodels/
│   ├── base_view_model.dart
│   ├── auth_view_model.dart
│   ├── home_view_model.dart
│   ├── catalog_view_model.dart
│   ├── product_detail_view_model.dart
│   ├── cart_view_model.dart
│   └── favorites_view_model.dart
└── views/
    ├── main_navigation_screen.dart    # BottomNavigationBar terpusat
    ├── widgets/
    │   └── product_card.dart          # Reusable card widget
    ├── auth/                          # LoginScreen & RegisterScreen
    ├── home/                          # HomeScreen
    ├── catalog/                       # CatalogScreen & ProductDetailScreen
    ├── cart/                          # CartScreen
    ├── favorites/                     # FavoritesScreen
    └── profile/                       # ProfileScreen
```

---

### 🔌 Menghubungkan ke Back-End Tim

1. Buka file [`lib/core/constants/api_endpoints.dart`](file:///d:/Metro/capstone/capstone/lib/core/constants/api_endpoints.dart).
2. Ubah `useMockData` menjadi `false`.
3. Sesuaikan `baseUrl` dengan alamat API backend tim.

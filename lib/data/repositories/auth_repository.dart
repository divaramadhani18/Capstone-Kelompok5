import '../../core/constants/api_endpoints.dart';
import '../../core/services/api_service.dart';
import '../../core/services/storage_service.dart';
import '../../models/user_model.dart';

/// Repository responsible for authentication and local session management.
class AuthRepository {
  final ApiService _apiService;
  final StorageService _storageService;

  AuthRepository({
    ApiService? apiService,
    StorageService? storageService,
  })  : _apiService = apiService ?? ApiService(),
        _storageService = storageService ?? StorageService();

  Future<UserModel> login(String email, String password) async {
    if (ApiEndpoints.useMockData) {
      await Future.delayed(const Duration(milliseconds: 500));
      final name = email.toLowerCase().contains('nadia')
          ? 'Nadia Larasati'
          : email.split('@').first;
      final user = UserModel(
        id: 'usr_mock_1',
        name: name,
        email: email,
        token: 'mock_jwt_token_${DateTime.now().millisecondsSinceEpoch}',
      );
      await _persistSession(user);
      return user;
    }

    final data = await _apiService.post(
      ApiEndpoints.login,
      body: {'email': email, 'password': password},
    );
    final user = UserModel.fromJson(data['data'] ?? data['user'] ?? data);
    await _persistSession(user);
    return user;
  }

  Future<UserModel> register(String name, String email, String password) async {
    if (ApiEndpoints.useMockData) {
      await Future.delayed(const Duration(milliseconds: 500));
      final user = UserModel(
        id: 'usr_mock_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        token: 'mock_jwt_token_${DateTime.now().millisecondsSinceEpoch}',
      );
      await _persistSession(user);
      return user;
    }

    final data = await _apiService.post(
      ApiEndpoints.register,
      body: {'name': name, 'email': email, 'password': password},
    );
    final user = UserModel.fromJson(data['data'] ?? data['user'] ?? data);
    await _persistSession(user);
    return user;
  }

  Future<UserModel> updateProfile({
    required UserModel currentUser,
    required String name,
    required String email,
  }) async {
    if (ApiEndpoints.useMockData) {
      await Future.delayed(const Duration(milliseconds: 350));
      final updated = UserModel(
        id: currentUser.id,
        name: name,
        email: email,
        token: currentUser.token,
        role: currentUser.role,
      );
      await _persistSession(updated);
      return updated;
    }

    final token = await _storageService.getToken();
    final data = await _apiService.post(
      ApiEndpoints.profile,
      body: {'name': name, 'email': email},
      token: token,
    );
    final updated = UserModel.fromJson(data['data'] ?? data['user'] ?? data);
    await _persistSession(updated);
    return updated;
  }

  Future<UserModel?> getSavedUser() => _storageService.getUser();

  Future<bool> isLoggedIn() => _storageService.isLoggedIn();

  Future<void> logout() => _storageService.clearSession();

  Future<void> _persistSession(UserModel user) async {
    if (user.token != null && user.token!.isNotEmpty) {
      await _storageService.saveToken(user.token!);
    }
    await _storageService.saveUser(user);
  }
}

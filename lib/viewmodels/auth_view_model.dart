import '../../data/repositories/auth_repository.dart';
import '../../models/user_model.dart';
import 'base_view_model.dart';

/// ViewModel managing user authentication, profile updates, and active session state.
class AuthViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  AuthViewModel({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepository();

  UserModel? _currentUser;
  bool _isLoggedIn = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> initSession() async {
    _isLoggedIn = await _authRepository.isLoggedIn();
    if (_isLoggedIn) {
      _currentUser = await _authRepository.getSavedUser();
    }
    safeNotifyListeners();
  }

  Future<bool> login(String email, String password) async {
    clearError();
    setLoading(true);
    try {
      _currentUser = await _authRepository.login(email, password);
      _isLoggedIn = true;
      return true;
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(String name, String email, String password) async {
    clearError();
    setLoading(true);
    try {
      _currentUser = await _authRepository.register(name, email, password);
      _isLoggedIn = true;
      return true;
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> updateProfile(String name, String email) async {
    if (_currentUser == null) return false;
    clearError();
    setLoading(true);
    try {
      _currentUser = await _authRepository.updateProfile(
        currentUser: _currentUser!,
        name: name,
        email: email,
      );
      return true;
    } catch (e) {
      setError(e.toString().replaceAll('Exception: ', ''));
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    _currentUser = null;
    _isLoggedIn = false;
    safeNotifyListeners();
  }
}

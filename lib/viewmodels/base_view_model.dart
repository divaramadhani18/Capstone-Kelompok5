import 'package:flutter/foundation.dart';

/// Base ViewModel providing common loading, error state, and safe notification.
abstract class BaseViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  bool _isDisposed = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null && _errorMessage!.isNotEmpty;

  @protected
  void setLoading(bool value) {
    _isLoading = value;
    safeNotifyListeners();
  }

  @protected
  void setError(String? message) {
    _errorMessage = message;
    safeNotifyListeners();
  }

  @protected
  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      safeNotifyListeners();
    }
  }

  @protected
  void safeNotifyListeners() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}

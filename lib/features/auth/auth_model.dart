import 'package:flutter/foundation.dart';

import '../../core/api/api_exception.dart';
import '../../core/storage/secure_store.dart';
import 'auth_repository.dart';

class AuthModel extends ChangeNotifier {
  AuthModel(this._repository, this._store);

  final AuthRepository _repository;
  final SecureStore _store;

  bool _signedIn = false;
  bool _loading = false;
  ApiException? _error;

  bool get signedIn => _signedIn;
  bool get loading => _loading;
  ApiException? get error => _error;

  Future<void> restoreSession() async {
    final token = await _store.readToken();

    _signedIn = token != null && token.isNotEmpty;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    if (_loading) return false;

    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final token = await _repository.signIn(email.trim(), password);

      await _store.saveToken(token);

      _signedIn = true;
      return true;
    } on ApiException catch (error) {
      _error = error;
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _store.clearToken();

    _signedIn = false;
    _error = null;
    notifyListeners();
  }
}

import 'package:flutter/foundation.dart';
import '../../core/storage/secure_store.dart';

class AuthModel extends ChangeNotifier {
  AuthModel(this._store);

  final SecureStore _store;
  String? _token;

  bool get isAuthenticated => _token != null;

  Future<void> init() async {
    _token = await _store.readToken();
    notifyListeners();
  }

  Future<void> login(String email) async {
    const fakeToken = 'session_jwt_token';
    await _store.saveToken(fakeToken);
    _token = fakeToken;
    notifyListeners();
  }

  Future<void> logout() async {
    await _store.clearToken();
    _token = null;
    notifyListeners();
  }
}

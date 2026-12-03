import 'dart:developer';
import 'package:flutter/foundation.dart';

import '../../core/api/api_exception.dart';
import 'user.dart';
import 'user_repository.dart';

class UsersModel extends ChangeNotifier {
  UsersModel(this._repo);

  final UserRepository _repo;

  List<User> _items = const [];
  bool _loading = false;
  ApiException? _error;
  bool _isOfflineCache = false;
  String _query = '';

  List<User> get items {
    if (_query.isEmpty) return List.unmodifiable(_items);
    final q = _query.toLowerCase();
    return _items
        .where((u) =>
            u.name.toLowerCase().contains(q) ||
            u.address.city.toLowerCase().contains(q))
        .toList();
  }

  bool get loading => _loading;
  ApiException? get error => _error;
  bool get isOfflineCache => _isOfflineCache;
  String get query => _query;

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _repo.getAll();
      _items = result.users;
      _isOfflineCache = result.fromCache;
    } on ApiException catch (e) {
      log('Failed to load users: ${e.message}', name: 'UsersModel');
      _error = e;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}

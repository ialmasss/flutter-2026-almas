import 'dart:developer';

import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_cache.dart';

class UsersResult {
  const UsersResult({
    required this.users,
    this.fromCache = false,
  });

  final List<User> users;
  final bool fromCache;
}

abstract interface class UserRepository {
  Future<UsersResult> getAll();
  Future<User> getById(int id);
  Future<User> create(User draft);
}

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api, [UsersCache? cache])
      : _cache = cache ?? UsersCache();

  final ApiClient _api;
  final UsersCache _cache;

  @override
  Future<UsersResult> getAll() async {
    try {
      final data = await _api.get('/users');
      if (data is! List) {
        throw const BadResponseException('users: expected JSON array');
      }
      final users = data
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList();
      _cache.save(users);
      return UsersResult(users: users);
    } on NoConnectionException {
      if (!_cache.isEmpty) {
        log('Returning cached users due to offline state', name: 'UserRepo');
        return UsersResult(users: _cache.items, fromCache: true);
      }
      rethrow;
    } on TypeError catch (e, st) {
      log('Contract mismatch parsing users',
          error: e, stackTrace: st, name: 'UserRepo');
      throw const BadResponseException('users: invalid field type in payload');
    }
  }

  @override
  Future<User> getById(int id) async {
    try {
      final data = await _api.get('/users/$id');
      if (data is! Map<String, dynamic>) {
        throw const BadResponseException('users: expected JSON object');
      }
      return User.fromJson(data);
    } on TypeError catch (e, st) {
      log('Contract mismatch parsing user $id',
          error: e, stackTrace: st, name: 'UserRepo');
      throw const BadResponseException('users: lat is not a String');
    }
  }

  @override
  Future<User> create(User draft) async {
    try {
      final data = await _api.post('/users', draft.toJson());
      if (data is! Map<String, dynamic>) {
        throw const BadResponseException('users: expected JSON object');
      }
      return User.fromJson(data);
    } on TypeError catch (e, st) {
      log('Contract mismatch creating user',
          error: e, stackTrace: st, name: 'UserRepo');
      throw const BadResponseException('users: invalid response payload');
    }
  }
}

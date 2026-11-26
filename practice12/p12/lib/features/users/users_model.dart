import 'package:flutter/foundation.dart';

import '../../core/network/api_client.dart';
import 'user.dart';
import 'user_repository.dart';

class UsersModel extends ChangeNotifier {
  UsersModel(this._repo);

  final UserRepository _repo;

  List<User> items = const [];
  bool loading = false;
  bool fromCache = false;
  Object? error;

  List<String> get cities =>
      ({for (final u in items) u.city}.where((c) => c.isNotEmpty).toList()
        ..sort());

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final r = await _repo.getAll();
      items = r.items;
      fromCache = r.fromCache;
    } on NoConnectionException catch (e) {
      error = e;
    } on ApiException catch (e) {
      error = e;
    }
    loading = false;
    notifyListeners();
  }
}

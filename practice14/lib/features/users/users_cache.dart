import 'user.dart';

class UsersCache {
  List<User> _items = const [];

  List<User> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;

  void save(List<User> users) {
    _items = List<User>.from(users);
  }

  void clear() {
    _items = const [];
  }
}

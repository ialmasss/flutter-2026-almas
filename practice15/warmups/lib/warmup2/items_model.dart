import 'package:flutter/foundation.dart';

import 'items_repository.dart';

/// The four states of a list screen. Sealed, so the UI switch is exhaustive.
sealed class ItemsState {
  const ItemsState();
}

final class ItemsLoading extends ItemsState {
  const ItemsLoading();
}

final class ItemsError extends ItemsState {
  const ItemsError(this.message);
  final String message;
}

final class ItemsEmpty extends ItemsState {
  const ItemsEmpty();
}

final class ItemsData extends ItemsState {
  const ItemsData(this.items);
  final List<String> items;
}

/// No BuildContext and no `mounted` here: the model only notifies.
class ItemsModel extends ChangeNotifier {
  ItemsModel(this._repo);

  final ItemsRepository _repo;
  ItemsState _state = const ItemsLoading();

  ItemsState get state => _state;

  Future<void> load() async {
    _state = const ItemsLoading();
    notifyListeners();
    try {
      final items = await _repo.getAll();
      _state = items.isEmpty ? const ItemsEmpty() : ItemsData(items);
    } on LoadFailure catch (e) {
      _state = ItemsError(e.message);
    }
    notifyListeners();
  }
}

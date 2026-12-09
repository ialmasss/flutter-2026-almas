abstract interface class ItemsRepository {
  Future<List<String>> getAll();
}

class LoadFailure implements Exception {
  const LoadFailure(this.message);
  final String message;

  @override
  String toString() => message;
}

/// Fails on demand: flip [failNext] or [returnEmpty] from the UI or a test.
class FakeItemsRepository implements ItemsRepository {
  FakeItemsRepository({
    this.failNext = false,
    this.returnEmpty = false,
    this.delay = const Duration(milliseconds: 600),
  });

  bool failNext;
  bool returnEmpty;
  final Duration delay;

  @override
  Future<List<String>> getAll() async {
    await Future<void>.delayed(delay);
    if (failNext) throw const LoadFailure('No connection');
    if (returnEmpty) return const [];
    return const ['Almaty', 'Astana', 'Shymkent', 'Karaganda', 'Aktobe'];
  }
}

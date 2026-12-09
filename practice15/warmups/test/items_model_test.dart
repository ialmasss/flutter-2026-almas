import 'package:flutter_test/flutter_test.dart';
import 'package:warmups/warmup2/items_model.dart';
import 'package:warmups/warmup2/items_repository.dart';

void main() {
  test('data', () async {
    final model = ItemsModel(FakeItemsRepository(delay: Duration.zero));
    await model.load();
    expect(model.state, isA<ItemsData>());
  });

  test('error, then Retry succeeds', () async {
    final repo = FakeItemsRepository(failNext: true, delay: Duration.zero);
    final model = ItemsModel(repo);
    await model.load();
    expect(model.state, isA<ItemsError>());

    repo.failNext = false;
    await model.load();
    expect(model.state, isA<ItemsData>());
  });

  test('empty', () async {
    final model = ItemsModel(
      FakeItemsRepository(returnEmpty: true, delay: Duration.zero),
    );
    await model.load();
    expect(model.state, isA<ItemsEmpty>());
  });
}

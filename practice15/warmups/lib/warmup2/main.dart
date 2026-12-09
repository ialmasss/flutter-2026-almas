import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'items_model.dart';
import 'items_repository.dart';

// Warm-up 2: loading / error + Retry / empty / data, four branches, one switch.
void main() {
  final repo = FakeItemsRepository();
  runApp(
    MultiProvider(
      providers: [
        Provider<FakeItemsRepository>.value(value: repo),
        ChangeNotifierProvider(create: (_) => ItemsModel(repo)..load()),
      ],
      child: const MaterialApp(title: 'Warm-up 2', home: ItemsScreen()),
    ),
  );
}

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ItemsModel>().state;
    return Scaffold(
      appBar: AppBar(title: const Text('Cities'), actions: const [_DemoMenu()]),
      body: switch (state) {
        ItemsLoading() => const Center(child: CircularProgressIndicator()),
        ItemsError(:final message) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () => context.read<ItemsModel>().load(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        ItemsEmpty() => const Center(child: Text('Nothing here yet')),
        ItemsData(:final items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (_, i) => ListTile(title: Text(items[i])),
        ),
      },
    );
  }
}

/// Demo-only switches so every state can be shown on demand.
class _DemoMenu extends StatelessWidget {
  const _DemoMenu();

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        context.read<FakeItemsRepository>()
          ..failNext = value == 'fail'
          ..returnEmpty = value == 'empty';
        context.read<ItemsModel>().load();
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: 'ok', child: Text('Load: data')),
        PopupMenuItem(value: 'fail', child: Text('Load: fail')),
        PopupMenuItem(value: 'empty', child: Text('Load: empty')),
      ],
    );
  }
}

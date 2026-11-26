import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../profile/profile_screen.dart';
import '../settings/settings_model.dart';
import '../settings/settings_screen.dart';
import 'user_detail_screen.dart';
import 'users_model.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final city = context.watch<SettingsModel>().city;
    final shown = city == null
        ? model.items
        : model.items.where((u) => u.city == city).toList();

    Widget body;
    if (model.loading && model.items.isEmpty) {
      body = const Center(child: CircularProgressIndicator());
    } else if (model.error != null && model.items.isEmpty) {
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48),
            const SizedBox(height: 8),
            const Text('Offline, and nothing saved yet'),
            const SizedBox(height: 8),
            FilledButton(onPressed: model.load, child: const Text('Retry')),
          ],
        ),
      );
    } else {
      body = Column(
        children: [
          if (model.fromCache)
            MaterialBanner(
              content: const Text('Saved data · no connection'),
              leading: const Icon(Icons.cloud_off),
              actions: [
                TextButton(onPressed: model.load, child: const Text('Retry')),
              ],
            ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: model.load,
              child: ListView.builder(
                itemCount: shown.length,
                itemBuilder: (_, i) {
                  final u = shown[i];
                  return ListTile(
                    title: Text(u.name),
                    subtitle: Text('${u.email} · ${u.city}'),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => UserDetailScreen(user: u),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: body,
    );
  }
}

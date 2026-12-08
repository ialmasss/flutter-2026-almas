import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'settings_model.dart';

/// Developer-only. Shown behind `if (kDebugMode)` in SettingsScreen, so the
/// tree-shaker removes it from release builds.
class DevHostTile extends StatelessWidget {
  const DevHostTile({super.key});

  Future<void> _edit(BuildContext context) async {
    final model = context.read<SettingsModel>();
    final messenger = ScaffoldMessenger.of(context);
    final current = await model.loadDevHost();
    if (!context.mounted) return;

    final controller = TextEditingController(text: current ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('API host'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'empty = build default'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null) return;

    await model.saveDevHost(result);
    messenger.showSnackBar(
      const SnackBar(content: Text('Saved. Restart the app to apply.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.developer_mode),
      title: const Text('Developer: API host'),
      subtitle: const Text('Debug builds only'),
      onTap: () => _edit(context),
    );
  }
}

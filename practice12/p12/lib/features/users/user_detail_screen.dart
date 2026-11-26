import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/storage/secure_store.dart';
import 'user.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});

  final User user;

  Future<void> _open(BuildContext context, Uri uri) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await launchUrl(uri);
    if (!ok) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No app can open this')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.email),
            title: Text(user.email),
            onTap: () => _open(context, Uri(scheme: 'mailto', path: user.email)),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: Text(user.phone),
            onTap: () =>
                _open(context, Uri(scheme: 'tel', path: user.phoneDigits)),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(user.website),
            onTap: () => _open(context, Uri.parse('https://${user.website}')),
          ),
          if (kDebugMode)
            ListTile(
              leading: const Icon(Icons.vpn_key),
              title: const Text('Copy token to clipboard (debug)'),
              onTap: () async {
                final messenger = ScaffoldMessenger.of(context);
                final token = await context.read<SecureStore>().readToken();
                if (token == null) return;
                await Clipboard.setData(ClipboardData(text: token));
                messenger.showSnackBar(
                  const SnackBar(content: Text('Token copied')),
                );
              },
            ),
        ],
      ),
    );
  }
}

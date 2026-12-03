import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/api/api_client.dart';
import 'core/env.dart';
import 'core/storage/secure_store.dart';
import 'features/auth/auth_model.dart';
import 'features/settings/settings_model.dart';
import 'features/settings/settings_screen.dart';
import 'features/users/user_repository.dart';
import 'features/users/users_model.dart';
import 'features/users/users_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final api = ApiClient(client: http.Client(), host: Env.apiHost);
  final UserRepository repo = HttpUserRepository(api);
  // final UserRepository repo = FakeUserRepository();

  final secureStore = SecureStore();
  final prefs = SharedPreferencesAsync();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UsersModel(repo)..load()),
        ChangeNotifierProvider(create: (_) => AuthModel(secureStore)..init()),
        ChangeNotifierProvider(create: (_) => SettingsModel(prefs)..load()),
      ],
      child: const UsersApp(),
    ),
  );
}

class UsersApp extends StatelessWidget {
  const UsersApp({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = context.watch<SettingsModel>().darkMode;
    return MaterialApp(
      title: 'Users Directory',
      theme: darkMode ? ThemeData.dark() : ThemeData.light(),
      home: const UsersScreen(),
      routes: {
        '/settings': (_) => const SettingsScreen(),
      },
    );
  }
}

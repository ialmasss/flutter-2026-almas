import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_exception.dart';
import 'user_detail_screen.dart';
import 'users_model.dart';
import 'widgets/offline_banner.dart';
import 'widgets/user_tile.dart';
import 'widgets/users_empty_view.dart';
import 'widgets/users_error_view.dart';
import 'widgets/users_filter_row.dart';
import 'widgets/users_header.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  String _errorLabel(ApiException error) {
    if (error is NoConnectionException) return 'No connection';
    return error.message;
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          if (model.isOfflineCache) const OfflineBanner(),
          UsersHeader(totalCount: model.items.length),
          UsersFilterRow(onChanged: model.setQuery),
          Expanded(child: _buildBody(context, model)),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, UsersModel model) {
    if (model.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (model.error != null) {
      return UsersErrorView(
        message: _errorLabel(model.error!),
        onRetry: model.load,
      );
    }
    if (model.items.isEmpty) {
      return UsersEmptyView(onRefresh: model.load);
    }
    return ListView.separated(
      itemCount: model.items.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final user = model.items[index];
        return UserTile(
          user: user,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => UserDetailScreen(user: user)),
          ),
        );
      },
    );
  }
}

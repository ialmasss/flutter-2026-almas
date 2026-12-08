import 'package:flutter/material.dart';

class UsersHeader extends StatelessWidget {
  const UsersHeader({
    super.key,
    required this.totalCount,
  });

  final int totalCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Directory',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Chip(
            label: Text('$totalCount users'),
          ),
        ],
      ),
    );
  }
}

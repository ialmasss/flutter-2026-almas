import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:users_api/features/users/users_model.dart';
import 'package:users_api/features/users/users_screen.dart';

import 'package:users_api/features/users/fake_user_repository.dart';

void main() {
  testWidgets('shows the offline view and Retry', (tester) async {
    // A small delay so the spinner is visible after Retry.
    const delay = Duration(milliseconds: 100);
    final model = UsersModel(FakeUserRepository(fail: true, delay: delay));
    await tester.runAsync(model.load);

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider.value(
          value: model,
          child: const UsersScreen(),
        ),
      ),
    );

    expect(find.text('No connection'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(delay);
    expect(find.text('No connection'), findsOneWidget);
  });
}

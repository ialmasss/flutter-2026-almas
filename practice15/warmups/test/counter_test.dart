import 'package:flutter_test/flutter_test.dart';
import 'package:warmups/warmup1/counter_model.dart';
import 'package:warmups/warmup1/main.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('both screens share one count', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CounterModel(),
        child: const CounterApp(),
      ),
    );
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Open second screen'));
    await tester.pumpAndSettle();
    expect(find.text('Same count: 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('Same count: 0'), findsOneWidget);
  });
}

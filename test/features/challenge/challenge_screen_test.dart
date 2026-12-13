import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wonderwall/features/challenge/challenge_screen.dart';

void main() {
  testWidgets('Challenge displays first question', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ChallengeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('World Challenge'), findsOneWidget);
    expect(find.text('QUESTION 1 OF 5'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);
  });

  testWidgets('Answer unlocks the next question', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MaterialApp(home: ChallengeScreen()));
    await tester.pumpAndSettle();

    final option = find.byType(ListTile).first;

    await tester.ensureVisible(option);
    await tester.tap(option);
    await tester.pumpAndSettle();

    final next = find.text('Next question');

    expect(next, findsOneWidget);

    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();

    expect(find.text('QUESTION 2 OF 5'), findsOneWidget);
  });
}

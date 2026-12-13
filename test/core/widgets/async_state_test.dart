import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wonderwall/core/api/api_exception.dart';
import 'package:wonderwall/core/widgets/async_state.dart';

void main() {
  Widget screen({
    bool loading = false,
    bool isEmpty = false,
    ApiException? error,
    VoidCallback? onRetry,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: AsyncState(
          loading: loading,
          error: error,
          isEmpty: isEmpty,
          onRetry: onRetry ?? () {},
          child: const Text('Catalogue content'),
        ),
      ),
    );
  }

  testWidgets('Loading displays progress indicator', (tester) async {
    await tester.pumpWidget(screen(loading: true));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Catalogue content'), findsNothing);
  });

  testWidgets('Success displays content', (tester) async {
    await tester.pumpWidget(screen());

    expect(find.text('Catalogue content'), findsOneWidget);
  });

  testWidgets('Empty displays empty message', (tester) async {
    await tester.pumpWidget(screen(isEmpty: true));

    expect(find.text('Nothing to discover yet.'), findsOneWidget);
  });

  testWidgets('Offline error displays retry button', (tester) async {
    await tester.pumpWidget(screen(error: const NoConnectionException()));

    expect(find.text('Try again'), findsOneWidget);
    expect(find.text('Catalogue content'), findsNothing);
  });

  testWidgets('Retry calls callback', (tester) async {
    var retries = 0;

    await tester.pumpWidget(
      screen(error: const NoConnectionException(), onRetry: () => retries++),
    );

    await tester.tap(find.text('Try again'));
    await tester.pump();

    expect(retries, 1);
  });

  testWidgets('Server error displays retry button', (tester) async {
    await tester.pumpWidget(screen(error: ServerException(503)));

    expect(find.text('Try again'), findsOneWidget);
  });
}

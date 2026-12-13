import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:wonderwall/core/storage/secure_store.dart';
import 'package:wonderwall/features/auth/auth_model.dart';
import 'package:wonderwall/features/auth/demo_auth_repository.dart';
import 'package:wonderwall/features/auth/login_screen.dart';

class LoginTestStore extends SecureStore {
  String? token;

  @override
  Future<String?> readToken() async => token;

  @override
  Future<void> saveToken(String value) async {
    token = value;
  }

  @override
  Future<void> clearToken() async {
    token = null;
  }
}

void main() {
  late AuthModel model;

  setUp(() {
    model = AuthModel(DemoAuthRepository(), LoginTestStore());
  });

  tearDown(() {
    model.dispose();
  });

  Widget createScreen() {
    return ChangeNotifierProvider.value(
      value: model,
      child: const MaterialApp(home: LoginScreen()),
    );
  }

  testWidgets('Login rejects empty credentials', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(createScreen());
    await tester.pumpAndSettle();

    final button = find.text('Begin exploring');

    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid email address'), findsOneWidget);

    expect(find.text('Use at least 8 characters'), findsOneWidget);

    expect(model.signedIn, isFalse);
  });

  testWidgets('Password visibility can be toggled', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(createScreen());
    await tester.pumpAndSettle();

    final password = find.byType(EditableText).last;

    expect(tester.widget<EditableText>(password).obscureText, isTrue);

    final toggle = find.byIcon(Icons.visibility_outlined);

    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pumpAndSettle();

    expect(tester.widget<EditableText>(password).obscureText, isFalse);
  });
}

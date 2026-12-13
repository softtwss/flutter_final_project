import 'package:flutter_test/flutter_test.dart';

import 'package:wonderwall/core/api/api_exception.dart';
import 'package:wonderwall/core/storage/secure_store.dart';
import 'package:wonderwall/features/auth/auth_model.dart';
import 'package:wonderwall/features/auth/demo_auth_repository.dart';

class MemorySecureStore extends SecureStore {
  String? token;

  @override
  Future<void> saveToken(String value) async {
    token = value;
  }

  @override
  Future<String?> readToken() async => token;

  @override
  Future<void> clearToken() async {
    token = null;
  }
}

void main() {
  late MemorySecureStore store;
  late DemoAuthRepository repository;
  late AuthModel model;

  setUp(() {
    store = MemorySecureStore();
    repository = DemoAuthRepository();
    model = AuthModel(repository, store);
  });

  tearDown(() => model.dispose());

  test('User is signed out initially', () {
    expect(model.signedIn, isFalse);
  });

  test('Valid credentials sign user in', () async {
    final result = await model.signIn('student@example.com', 'password123');

    expect(result, isTrue);
    expect(model.signedIn, isTrue);
    expect(model.loading, isFalse);
  });

  test('Successful login stores token', () async {
    await model.signIn('student@example.com', 'password123');

    expect(store.token, 'wonderwall-demo-user01');
  });

  test('Invalid credentials are rejected', () async {
    final result = await model.signIn('student@example.com', '123');

    expect(result, isFalse);
    expect(model.signedIn, isFalse);
    expect(model.error, isA<UnauthorizedException>());
  });

  test('Saved token restores session', () async {
    store.token = 'wonderwall-demo-user01';

    await model.restoreSession();

    expect(model.signedIn, isTrue);
  });

  test('Sign out clears token', () async {
    await model.signIn('student@example.com', 'password123');

    await model.signOut();

    expect(model.signedIn, isFalse);
    expect(store.token, isNull);
  });

  test('Offline login exposes connection error', () async {
    repository.fail = true;

    final result = await model.signIn('student@example.com', 'password123');

    expect(result, isFalse);
    expect(model.error, isA<NoConnectionException>());
    expect(model.loading, isFalse);
  });
}

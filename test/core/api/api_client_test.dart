import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:wonderwall/core/api/api_client.dart';
import 'package:wonderwall/core/api/api_exception.dart';
import 'package:wonderwall/core/storage/secure_store.dart';

void main() {
  ApiClient createClient(MockClient mock) {
    final client = ApiClient(
      mock,
      host: 'example.com',
      secureStore: SecureStore(),
    );

    addTearDown(client.close);
    return client;
  }

  test('GET parses successful JSON response', () async {
    final client = createClient(
      MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.scheme, 'https');

        return http.Response('{"success":true}', 200);
      }),
    );

    final result = await client.get('/test');

    expect(result['success'], isTrue);
  });

  test('401 maps to UnauthorizedException', () async {
    final client = createClient(
      MockClient((_) async => http.Response('', 401)),
    );

    await expectLater(
      client.get('/test'),
      throwsA(isA<UnauthorizedException>()),
    );
  });

  test('404 maps to NotFoundException', () async {
    final client = createClient(
      MockClient((_) async => http.Response('', 404)),
    );

    await expectLater(client.get('/test'), throwsA(isA<NotFoundException>()));
  });

  test('500 maps to ServerException', () async {
    final client = createClient(
      MockClient((_) async => http.Response('', 500)),
    );

    await expectLater(client.get('/test'), throwsA(isA<ServerException>()));
  });

  test('429 maps to ClientException', () async {
    final client = createClient(
      MockClient((_) async => http.Response('', 429)),
    );

    await expectLater(client.get('/test'), throwsA(isA<ClientException>()));
  });

  test('SocketException maps to NoConnectionException', () async {
    final client = createClient(
      MockClient((_) async {
        throw const SocketException('Offline');
      }),
    );

    await expectLater(
      client.get('/test'),
      throwsA(isA<NoConnectionException>()),
    );
  });

  test('Invalid JSON maps to BadResponseException', () async {
    final client = createClient(
      MockClient((_) async => http.Response('invalid json', 200)),
    );

    await expectLater(
      client.get('/test'),
      throwsA(isA<BadResponseException>()),
    );
  });

  test('POST sends JSON and accepts 201', () async {
    final client = createClient(
      MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.body, contains('Socotra'));

        return http.Response('{"id":"1"}', 201);
      }),
    );

    final result = await client.post('/test', {'title': 'Socotra'});

    expect(result['id'], '1');
  });

  test('DELETE accepts 204 without JSON body', () async {
    final client = createClient(
      MockClient((request) async {
        expect(request.method, 'DELETE');

        return http.Response('', 204);
      }),
    );

    await client.delete('/test/1');
  });
}

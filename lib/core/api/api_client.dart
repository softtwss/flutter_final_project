import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:wonderwall/core/env.dart';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../storage/secure_store.dart';
import 'api_exception.dart';

class ApiClient {
  ApiClient(
    this._client, {
    required this.host,
    required this.secureStore,
    this.onUnauthorized,
  });

  factory ApiClient.create({
    required String host,
    required SecureStore secureStore,
    Future<void> Function()? onUnauthorized,
  }) {
    return ApiClient(
      http.Client(),
      host: host,
      secureStore: secureStore,
      onUnauthorized: onUnauthorized,
    );
  }

  final Future<void> Function()? onUnauthorized;

  final http.Client _client;
  final String host;
  final SecureStore secureStore;

  Future<Map<String, String>> _headers() async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'User-Agent': 'Wonderwall/1.0 (KBTU educational project)',
    };

    if (host == Env.collectionHost) {
      final token = await secureStore.readToken();

      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  Future<dynamic> get(String path, {Map<String, String>? query}) {
    return _send('GET', path, query: query);
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) {
    return _send('POST', path, body: body);
  }

  Future<dynamic> put(String path, Map<String, dynamic> body) {
    return _send('PUT', path, body: body);
  }

  Future<void> delete(String path) async {
    await _send('DELETE', path);
  }

  Future<dynamic> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.https(host, path, query);
    final stopwatch = Stopwatch()..start();

    try {
      final request = http.Request(method, uri);
      request.headers.addAll(await _headers());

      if (body != null) {
        request.body = jsonEncode(body);
      }

      final response = await _client
          .send(request)
          .then(http.Response.fromStream)
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        developer.log(
          '$method $path ${response.statusCode} '
          '${stopwatch.elapsedMilliseconds}ms',
          name: 'api',
        );
      }

      if (response.statusCode == 401 && host == Env.collectionHost) {
        await onUnauthorized?.call();
      }

      _checkStatus(response.statusCode);

      if (method == 'DELETE') {
        return null;
      }

      if (method == 'POST' && response.statusCode != 201) {
        throw const BadResponseException('Expected 201 Created');
      }

      return jsonDecode(utf8.decode(response.bodyBytes));
    } on SocketException {
      throw const NoConnectionException();
    } on TimeoutException {
      throw const NoConnectionException();
    } on http.ClientException {
      throw const NoConnectionException();
    } on FormatException {
      throw const BadResponseException('Invalid JSON');
    } finally {
      stopwatch.stop();
    }
  }

  void _checkStatus(int status) {
    if (status == 401) {
      throw const UnauthorizedException();
    }

    if (status == 404) {
      throw const NotFoundException();
    }

    if (status >= 500) {
      throw ServerException(status);
    }

    if (status >= 400) {
      throw ClientException(status);
    }

    if (status < 200 || status >= 300) {
      throw BadResponseException('Unexpected HTTP status: $status');
    }
  }

  void close() {
    _client.close();
  }
}

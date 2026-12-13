import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class CatalogueCache {
  final Map<String, String> _memory = {};

  Future<File> _file(String key) async {
    final directory = await getApplicationDocumentsDirectory();
    final safeKey = base64Url.encode(utf8.encode(key));

    return File('${directory.path}/catalogue_$safeKey.json');
  }

  Future<void> save(String key, List<Map<String, dynamic>> items) async {
    final encoded = jsonEncode(items);

    if (kIsWeb) {
      _memory[key] = encoded;
      return;
    }

    final file = await _file(key);
    final temporary = File('${file.path}.tmp');

    await temporary.writeAsString(encoded, flush: true);
    await temporary.rename(file.path);
  }

  Future<List<Map<String, dynamic>>?> read(String key) async {
    String? encoded;

    if (kIsWeb) {
      encoded = _memory[key];
    } else {
      final file = await _file(key);

      if (!await file.exists()) return null;

      encoded = await file.readAsString();
    }

    if (encoded == null) return null;

    final data = jsonDecode(encoded) as List<dynamic>;

    return data.map((item) => item as Map<String, dynamic>).toList();
  }
}

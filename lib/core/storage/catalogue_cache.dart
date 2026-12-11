import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

class CatalogueCache {
  Future<File> _file(String key) async {
    final directory = await getApplicationDocumentsDirectory();
    final safeKey = base64Url.encode(utf8.encode(key));

    return File('${directory.path}/catalogue_$safeKey.json');
  }

  Future<void> save(String key, List<Map<String, dynamic>> items) async {
    final file = await _file(key);
    await file.writeAsString(jsonEncode(items));
  }

  Future<List<Map<String, dynamic>>?> read(String key) async {
    final file = await _file(key);

    if (!await file.exists()) return null;

    final data = jsonDecode(await file.readAsString()) as List<dynamic>;

    return data.map((item) => item as Map<String, dynamic>).toList();
  }
}

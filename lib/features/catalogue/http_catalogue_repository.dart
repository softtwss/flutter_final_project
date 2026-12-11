import 'summer_place.dart';

import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:wonderwall/core/env.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import '../../core/storage/catalogue_cache.dart';
import 'catalogue_repository.dart';
import 'catalogue_result.dart';
import 'place.dart';

class HttpCatalogueRepository implements CatalogueRepository {
  HttpCatalogueRepository(this._api, this._cache);

  final ApiClient _api;
  final CatalogueCache _cache;

  Map<String, String> get _baseQuery => {
    'action': 'query',
    'prop': 'pageimages|extracts|info',
    'exintro': '1',
    'explaintext': '1',
    'pithumbsize': '800',
    'inprop': 'url',
    'format': 'json',
    'formatversion': '2',
    'redirects': '1',
  };

  @override
  Future<CatalogueResult> getAll({String query = ''}) async {
    final search = query.trim();
    final cacheKey = search.isEmpty ? 'featured' : 'search_$search';

    try {
      final items = search.isEmpty
          ? await _loadSummerPlaces()
          : _parsePages(
              await _api.get(
                Env.cataloguePath,
                query: {
                  ..._baseQuery,
                  'generator': 'search',
                  'gsrsearch': search,
                  'gsrlimit': '20',
                  'gsrnamespace': '0',
                },
              ),
            );

      try {
        await _cache.save(
          cacheKey,
          items.map((place) => place.toJson()).toList(),
        );
      } on FileSystemException catch (error) {
        if (kDebugMode) {
          developer.log(
            'Catalogue cache write failed',
            error: error,
            name: 'cache',
          );
        }
      }

      return CatalogueResult(items);
    } on NoConnectionException {
      try {
        final cached = await _cache.read(cacheKey);

        if (cached != null) {
          return CatalogueResult(
            cached.map(Place.fromJson).toList(),
            fromCache: true,
          );
        }
      } on FileSystemException {
        throw const NoConnectionException();
      } on FormatException {
        throw const NoConnectionException();
      } on TypeError {
        throw const NoConnectionException();
      }

      rethrow;
    }
  }

  @override
  Future<Place> getById(int id) async {
    final result = await _api.get(
      Env.cataloguePath,
      query: {..._baseQuery, 'pageids': id.toString()},
    );

    final items = _parsePages(result);

    if (items.isEmpty) {
      throw const NotFoundException();
    }

    return items.first;
  }

  Future<List<Place>> _loadSummerPlaces() async {
    final items = <Place>[];
    final titles = SummerPlace.all.map((p) => p.title).toList();

    for (var i = 0; i < titles.length; i += 10) {
      final batch = titles.skip(i).take(10).join('|');

      final result = await _api.get(
        Env.cataloguePath,
        query: {
          ..._baseQuery,
          'titles': batch,
          'exlimit': '10',
          'pilicense': 'free',
        },
      );

      items.addAll(_parsePages(result));
    }

    return items;
  }

  List<Place> _parsePages(dynamic result) {
    try {
      final root = result as Map<String, dynamic>;

      if (root.containsKey('error')) {
        throw const BadResponseException('Wikipedia API returned an error');
      }

      final query = root['query'] as Map<String, dynamic>?;
      final pages = query?['pages'] as List<dynamic>? ?? [];

      final validPages = pages
          .cast<Map<String, dynamic>>()
          .where((page) => page['missing'] != true)
          .toList();

      validPages.sort(
        (a, b) =>
            ((a['index'] as num?) ?? 0).compareTo((b['index'] as num?) ?? 0),
      );

      return validPages.map(Place.fromJson).toList();
    } on TypeError {
      throw const BadResponseException(
        'Catalogue: invalid page or thumbnail field',
      );
    }
  }
}

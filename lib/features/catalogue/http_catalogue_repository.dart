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

  List<Place> _filterPlaces(List<Place> items, String search) {
    final query = search.trim().toLowerCase();

    if (query.isEmpty) return items;

    return items.where((place) {
      final metadata = SummerPlace.find(place.title);

      return place.title.toLowerCase().contains(query) ||
          (metadata?.country.toLowerCase().contains(query) ?? false) ||
          (metadata?.description.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  List<Place>? _sessionCatalogue;
  Future<CatalogueResult>? _pendingCatalogue;
  bool _sessionFromCache = false;

  @override
  Future<CatalogueResult> getAll({String query = ''}) async {
    final session = _sessionCatalogue;
    if (session != null && query.trim().isNotEmpty) {
      return CatalogueResult(
        _filterPlaces(session, query),
        fromCache: _sessionFromCache,
      );
    }

    final pending = _pendingCatalogue ??= _loadCatalogue();

    try {
      final result = await pending;
      return CatalogueResult(
        _filterPlaces(result.items, query),
        fromCache: result.fromCache,
      );
    } finally {
      if (identical(_pendingCatalogue, pending)) {
        _pendingCatalogue = null;
      }
    }
  }

  Future<CatalogueResult> _loadCatalogue() async {
    const cacheKey = 'featured';

    try {
      final items = await _loadSummerPlaces();

      _sessionCatalogue = items;
      _sessionFromCache = false;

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
    } on ApiException catch (error) {
      final canUseCache =
          error is NoConnectionException ||
          (error is ClientException && error.statusCode == 429);

      if (!canUseCache) rethrow;

      final session = _sessionCatalogue;

      if (session != null && session.isNotEmpty) {
        _sessionFromCache = true;
        return CatalogueResult(session, fromCache: true);
      }

      try {
        final cached = await _cache.read(cacheKey);

        if (cached != null && cached.isNotEmpty) {
          final items = cached.map(Place.fromJson).toList();
          _sessionCatalogue = items;
          _sessionFromCache = true;
          return CatalogueResult(items, fromCache: true);
        }
      } on FileSystemException {
        throw error;
      } on FormatException {
        throw error;
      } on TypeError {
        throw error;
      }

      rethrow;
    }
  }

  @override
  Future<Place> getById(int id) async {
    final session = _sessionCatalogue;

    if (session != null) {
      for (final place in session) {
        if (place.id == id) return place;
      }
    }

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

      if (i + 10 < titles.length) {
        await Future<void>.delayed(const Duration(milliseconds: 800));
      }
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

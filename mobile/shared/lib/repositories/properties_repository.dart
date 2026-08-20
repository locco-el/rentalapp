import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/property.dart';

class PropertiesRepository {
  PropertiesRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<Property>>> list(String organizationId) async {
    final cacheKey = 'properties:$organizationId';
    try {
      final json = await _api.get('/api/properties');
      final items = (json as List).map((e) => Property.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Property>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Property.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<Property> get(String id) async => Property.fromJson(await _api.get('/api/properties/$id'));
  Future<Property> create(Map<String, dynamic> body) async =>
      Property.fromJson(await _api.post('/api/properties', body: body));
  Future<Property> update(String id, Map<String, dynamic> body) async =>
      Property.fromJson(await _api.put('/api/properties/$id', body: body));
  Future<void> delete(String id) async => _api.delete('/api/properties/$id');
}
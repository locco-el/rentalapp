import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/unit.dart';

class UnitsRepository {
  UnitsRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<Unit>>> list(String propertyId) async {
    final cacheKey = 'units:$propertyId';
    try {
      final json = await _api.get('/api/units', query: {'property_id': propertyId});
      final items = (json as List).map((e) => Unit.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Unit>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Unit.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<Unit> get(String id) async => Unit.fromJson(await _api.get('/api/units/$id'));
  Future<Unit> create(Map<String, dynamic> body) async =>
      Unit.fromJson(await _api.post('/api/units', body: body));
  Future<Unit> update(String id, Map<String, dynamic> body) async =>
      Unit.fromJson(await _api.put('/api/units/$id', body: body));
  Future<Unit> updateStatus(String id, String status) async =>
      Unit.fromJson(await _api.put('/api/units/$id/status', body: {'status': status}));
  Future<void> delete(String id) async => _api.delete('/api/units/$id');
}
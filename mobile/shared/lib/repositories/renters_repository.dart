import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/renter.dart';

class RentersRepository {
  RentersRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<Renter>>> list(String organizationId) async {
    final cacheKey = 'renters:$organizationId';
    try {
      final json = await _api.get('/api/renters');
      final items = (json as List).map((e) => Renter.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Renter>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Renter.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<Renter> get(String id) async => Renter.fromJson(await _api.get('/api/renters/$id'));
  Future<Renter> create(Map<String, dynamic> body) async =>
      Renter.fromJson(await _api.post('/api/renters', body: body));
  Future<Renter> update(String id, Map<String, dynamic> body) async =>
      Renter.fromJson(await _api.put('/api/renters/$id', body: body));
  Future<void> delete(String id) async => _api.delete('/api/renters/$id');
}
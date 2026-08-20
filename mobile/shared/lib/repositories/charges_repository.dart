import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/charge.dart';

class ChargesRepository {
  ChargesRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<Charge>>> list(String organizationId) async {
    final cacheKey = 'charges:$organizationId';
    try {
      final json = await _api.get('/api/charges');
      final items = (json as List).map((e) => Charge.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Charge>>> listByLease(String leaseId) async {
    final cacheKey = 'charges:lease:$leaseId';
    try {
      final json = await _api.get('/api/charges', query: {'lease_id': leaseId});
      final items = (json as List).map((e) => Charge.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Charge>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Charge.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<Charge> get(String id) async => Charge.fromJson(await _api.get('/api/charges/$id'));
  Future<Charge> create(Map<String, dynamic> body) async =>
      Charge.fromJson(await _api.post('/api/charges', body: body));
  Future<Charge> void_(String id) async => Charge.fromJson(await _api.put('/api/charges/$id/void'));
}
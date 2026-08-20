import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/refund.dart';

class RefundsRepository {
  RefundsRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<Refund>>> list(String organizationId) async {
    final cacheKey = 'refunds:$organizationId';
    try {
      final json = await _api.get('/api/refunds');
      final items = (json as List).map((e) => Refund.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Refund>>> listByLease(String leaseId) async {
    final cacheKey = 'refunds:lease:$leaseId';
    try {
      final json = await _api.get('/api/refunds', query: {'lease_id': leaseId});
      final items = (json as List).map((e) => Refund.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Refund>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Refund.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<Refund> get(String id) async => Refund.fromJson(await _api.get('/api/refunds/$id'));
  Future<Refund> create(Map<String, dynamic> body) async =>
      Refund.fromJson(await _api.post('/api/refunds', body: body));
  Future<Refund> void_(String id) async => Refund.fromJson(await _api.put('/api/refunds/$id/void'));
}
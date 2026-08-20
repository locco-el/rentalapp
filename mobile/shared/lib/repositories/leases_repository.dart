import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/lease.dart';
import '../models/renter.dart';

class LeasesRepository {
  LeasesRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<Lease>>> list(String organizationId) async {
    final cacheKey = 'leases:$organizationId';
    try {
      final json = await _api.get('/api/leases');
      final items = (json as List).map((e) => Lease.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Lease>>> listByUnit(String unitId) async {
    final cacheKey = 'leases:unit:$unitId';
    try {
      final json = await _api.get('/api/leases', query: {'unit_id': unitId});
      final items = (json as List).map((e) => Lease.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Lease>>> listPending(String organizationId) async {
    final cacheKey = 'leases:pending:$organizationId';
    try {
      final json = await _api.get('/api/leases/pending');
      final items = (json as List).map((e) => Lease.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Lease>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Lease.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<Lease> get(String id) async => Lease.fromJson(await _api.get('/api/leases/$id'));
  Future<Lease> create(Map<String, dynamic> body) async =>
      Lease.fromJson(await _api.post('/api/leases', body: body));
  Future<Lease> update(String id, Map<String, dynamic> body) async =>
      Lease.fromJson(await _api.put('/api/leases/$id', body: body));
  Future<Lease> updateStatus(String id, String status) async =>
      Lease.fromJson(await _api.put('/api/leases/$id/status', body: {'status': status}));
  Future<Lease> terminate(String id, Map<String, dynamic> body) async =>
      Lease.fromJson(await _api.put('/api/leases/$id/terminate', body: body));
  Future<void> delete(String id) async => _api.delete('/api/leases/$id');

  Future<List<Renter>> listRenters(String leaseId) async {
    final json = await _api.get('/api/leases/$leaseId/renters');
    return (json as List).map((e) => Renter.fromJson(e)).toList();
  }

  Future<void> addRenter(String leaseId, String renterId, {bool isPrimary = false}) =>
      _api.post('/api/leases/$leaseId/renters', body: {
        'renter_id': renterId,
        'is_primary': isPrimary,
      });

  Future<void> removeRenter(String leaseId, String renterId) =>
      _api.delete('/api/leases/$leaseId/renters/$renterId');

  Future<Lease> approve(String id) async => Lease.fromJson(await _api.put('/api/leases/$id/approve'));
  Future<void> reject(String id) => _api.put('/api/leases/$id/reject');
}
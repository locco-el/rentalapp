import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/payment.dart';

class PaymentsRepository {
  PaymentsRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<Payment>>> list(String organizationId) async {
    final cacheKey = 'payments:$organizationId';
    try {
      final json = await _api.get('/api/payments');
      final items = (json as List).map((e) => Payment.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Payment>>> listByLease(String leaseId) async {
    final cacheKey = 'payments:lease:$leaseId';
    try {
      final json = await _api.get('/api/leases/$leaseId/payments');
      final items = (json as List).map((e) => Payment.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Payment>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Payment.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<Payment> get(String id) async => Payment.fromJson(await _api.get('/api/payments/$id'));
  Future<Payment> create(Map<String, dynamic> body) async =>
      Payment.fromJson(await _api.post('/api/payments', body: body));
  Future<Payment> confirm(String id) async =>
      Payment.fromJson(await _api.put('/api/payments/$id/confirm'));
  Future<Payment> void_(String id, {String? reason}) async =>
      Payment.fromJson(await _api.put('/api/payments/$id/void',
          body: reason == null ? null : {'reason': reason}));
}
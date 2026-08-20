import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/rent_invoice.dart';

class RentInvoicesRepository {
  RentInvoicesRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<RentInvoice>>> list(String organizationId) async {
    final cacheKey = 'invoices:$organizationId';
    try {
      final json = await _api.get('/api/invoices');
      final items = (json as List).map((e) => RentInvoice.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<RentInvoice>>> listByLease(String leaseId) async {
    final cacheKey = 'invoices:lease:$leaseId';
    try {
      final json = await _api.get('/api/leases/$leaseId/invoices');
      final items = (json as List).map((e) => RentInvoice.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<RentInvoice>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => RentInvoice.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<RentInvoice> get(String id) async =>
      RentInvoice.fromJson(await _api.get('/api/invoices/$id'));
  Future<RentInvoice> void_(String id) async =>
      RentInvoice.fromJson(await _api.put('/api/invoices/$id/void'));
  Future<void> generateForLease(String leaseId, {String? throughDate}) =>
      _api.post('/api/leases/$leaseId/generate-invoices',
          body: throughDate == null ? null : {'through_date': throughDate});
  Future<void> generateForOrg({String? throughDate}) =>
      _api.post('/api/invoices/generate',
          body: throughDate == null ? null : {'through_date': throughDate});
}
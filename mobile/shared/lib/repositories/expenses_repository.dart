import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/operational_expense.dart';

class ExpensesRepository {
  ExpensesRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<OperationalExpense>>> list(String propertyId) async {
    final cacheKey = 'expenses:$propertyId';
    try {
      final json = await _api.get('/api/expenses', query: {'property_id': propertyId});
      final items = (json as List).map((e) => OperationalExpense.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<OperationalExpense>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => OperationalExpense.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<OperationalExpense> get(String id) async =>
      OperationalExpense.fromJson(await _api.get('/api/expenses/$id'));
  Future<OperationalExpense> create(Map<String, dynamic> body) async =>
      OperationalExpense.fromJson(await _api.post('/api/expenses', body: body));
  Future<OperationalExpense> update(String id, Map<String, dynamic> body) async =>
      OperationalExpense.fromJson(await _api.put('/api/expenses/$id', body: body));
  Future<void> delete(String id) async => _api.delete('/api/expenses/$id');
}
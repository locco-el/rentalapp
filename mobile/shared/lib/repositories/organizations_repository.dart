import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/organization.dart';

class OrganizationsRepository {
  OrganizationsRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<Organization>> get(String organizationId) async {
    final cacheKey = 'organization:$organizationId';
    try {
      final json = await _api.get('/api/organizations');
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(Organization.fromJson(json));
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<Organization>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    return CachedResult(Organization.fromJson(jsonDecode(raw)), isFromCache: true);
  }

  Future<Organization> update(Map<String, dynamic> body) async =>
      Organization.fromJson(await _api.put('/api/organizations', body: body));
}
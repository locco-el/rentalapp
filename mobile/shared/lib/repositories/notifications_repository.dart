import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/app_notification.dart';

class NotificationsRepository {
  NotificationsRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<AppNotification>>> list(String organizationId) async {
    final cacheKey = 'notifications:$organizationId';
    try {
      final json = await _api.get('/api/notifications');
      final items = (json as List).map((e) => AppNotification.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<AppNotification>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => AppNotification.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<void> markRead(String id) => _api.put('/api/notifications/$id/read');
  Future<void> runChecks() => _api.post('/api/notifications/run-checks');
}
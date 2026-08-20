import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/maintenance_request.dart';

class MaintenanceRepository {
  MaintenanceRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<MaintenanceRequest>>> list(String organizationId) async {
    final cacheKey = 'maintenance:$organizationId';
    try {
      final json = await _api.get('/api/maintenance-requests');
      final items = (json as List).map((e) => MaintenanceRequest.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<MaintenanceRequest>>> _readCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => MaintenanceRequest.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<MaintenanceRequest> get(String id) async =>
      MaintenanceRequest.fromJson(await _api.get('/api/maintenance-requests/$id'));
  Future<MaintenanceRequest> create(Map<String, dynamic> body) async =>
      MaintenanceRequest.fromJson(await _api.post('/api/maintenance-requests', body: body));
  Future<MaintenanceRequest> updateStatus(String id, String status, {String? resolutionNotes}) async =>
      MaintenanceRequest.fromJson(await _api.put('/api/maintenance-requests/$id/status', body: {
        'status': status,
        if (resolutionNotes != null) 'resolution_notes': resolutionNotes,
      }));
  Future<MaintenanceRequest> assign(String id, String assignedTo) async =>
      MaintenanceRequest.fromJson(await _api.put('/api/maintenance-requests/$id/assign', body: {
        'assigned_to': assignedTo,
      }));
  Future<void> delete(String id) async => _api.delete('/api/maintenance-requests/$id');
}
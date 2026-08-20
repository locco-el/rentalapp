import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../api/api_client.dart';
import '../db/app_database.dart';
import '../db/cached_result.dart';
import '../models/conversation.dart';
import '../models/message.dart';

class MessagesRepository {
  MessagesRepository(this._api, this._db);
  final ApiClient _api;
  final AppDatabase _db;

  Future<CachedResult<List<Conversation>>> listConversations(String organizationId) async {
    final cacheKey = 'conversations:$organizationId';
    try {
      final json = await _api.get('/api/conversations');
      final items = (json as List).map((e) => Conversation.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readConversationsCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readConversationsCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Conversation>>> _readConversationsCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Conversation.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<CachedResult<List<Message>>> listMessages(String renterId) async {
    final cacheKey = 'messages:$renterId';
    try {
      final json = await _api.get('/api/renters/$renterId/messages');
      final items = (json as List).map((e) => Message.fromJson(e)).toList();
      await _db.put(cacheKey, jsonEncode(json));
      return CachedResult(items);
    } on SocketException catch (e) {
      return _readMessagesCache(cacheKey, e);
    } on TimeoutException catch (e) {
      return _readMessagesCache(cacheKey, e);
    }
  }

  Future<CachedResult<List<Message>>> _readMessagesCache(String key, Object error) async {
    final raw = await _db.get(key);
    if (raw == null) throw error;
    final items = (jsonDecode(raw) as List).map((e) => Message.fromJson(e)).toList();
    return CachedResult(items, isFromCache: true);
  }

  Future<Message> sendMessage(String renterId, String body) async =>
      Message.fromJson(await _api.post('/api/renters/$renterId/messages', body: {'body': body}));
}
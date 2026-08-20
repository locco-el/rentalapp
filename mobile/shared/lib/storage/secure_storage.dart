import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const kAccessTokenKey = 'access_token';
const kRefreshTokenKey = 'refresh_token';
const kActorTypeKey = 'actor_type';   // 'staff' or 'rep' — landlord_app only
const kActiveOrgIdKey = 'active_org_id'; // rep only

class SecureStorage {
  final _storage = const FlutterSecureStorage();

  Future<void> write(String key, String value) => _storage.write(key: key, value: value);
  Future<String?> read(String key) => _storage.read(key: key);
  Future<void> delete(String key) => _storage.delete(key: key);
  Future<void> deleteAll() => _storage.deleteAll();
}

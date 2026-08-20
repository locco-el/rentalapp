import 'api_client.dart';
import '../models/auth_result.dart';
import '../models/staff_user.dart';
import '../models/renter.dart';
import '../models/rep.dart';
import '../models/organization.dart';

class AuthApi {
  AuthApi(this._api);
  final ApiClient _api;

  // --- Staff ---
  Future<AuthResult<StaffUser>> staffLogin(String identifier, String password) async =>
      AuthResult.staff(await _api.post('/api/auth/login', body: {
        'identifier': identifier,
        'password': password,
      }));

  Future<AuthResult<StaffUser>> staffRegister(Map<String, dynamic> body) async =>
      AuthResult.staff(await _api.post('/api/auth/register', body: body));

  Future<AuthResult<StaffUser>> staffRefresh(String refreshToken) async =>
      AuthResult.staff(await _api.post('/api/auth/refresh', body: {
        'refresh_token': refreshToken,
      }));

  Future<void> staffLogout(String refreshToken) =>
      _api.post('/api/auth/logout', body: {'refresh_token': refreshToken});

  // --- Renter ---
  Future<AuthResult<Renter>> renterLogin(String identifier, String password) async =>
      AuthResult.renter(await _api.post('/api/renter/auth/login', body: {
        'identifier': identifier,
        'password': password,
      }));

  Future<AuthResult<Renter>> renterAcceptInvite(String inviteToken, String password) async =>
      AuthResult.renter(await _api.post('/api/renter/auth/accept-invite', body: {
        'invite_token': inviteToken,
        'password': password,
      }));

  Future<AuthResult<Renter>> renterRefresh(String refreshToken) async =>
      AuthResult.renter(await _api.post('/api/renter/auth/refresh', body: {
        'refresh_token': refreshToken,
      }));

  Future<void> renterLogout(String refreshToken) =>
      _api.post('/api/renter/auth/logout', body: {'refresh_token': refreshToken});

  // --- Rep ---
  Future<AuthResult<Rep>> repLogin(String identifier, String password) async =>
      AuthResult.rep(await _api.post('/api/rep/auth/login', body: {
        'identifier': identifier,
        'password': password,
      }));

  Future<AuthResult<Rep>> repAcceptInvite(String inviteToken, String password) async =>
      AuthResult.rep(await _api.post('/api/rep/auth/accept-invite', body: {
        'invite_token': inviteToken,
        'password': password,
      }));

  Future<AuthResult<Rep>> repRefresh(String refreshToken) async =>
      AuthResult.rep(await _api.post('/api/rep/auth/refresh', body: {
        'refresh_token': refreshToken,
      }));

  Future<void> repLogout(String refreshToken) =>
      _api.post('/api/rep/auth/logout', body: {'refresh_token': refreshToken});

  Future<List<Organization>> repOrganizations() async {
    final json = await _api.get('/api/rep/organizations');
    return (json as List).map((e) => Organization.fromJson(e)).toList();
  }
}
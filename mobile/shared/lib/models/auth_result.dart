import 'renter.dart';
import 'rep.dart';
import 'staff_user.dart';

class AuthResult<T> {
  final String accessToken;
  final String refreshToken;
  final T actor;

  const AuthResult({
    required this.accessToken,
    required this.refreshToken,
    required this.actor,
  });

  static AuthResult<StaffUser> staff(Map<String, dynamic> json) => AuthResult(
        accessToken: json['access_token'],
        refreshToken: json['refresh_token'],
        actor: StaffUser.fromJson(json['user']),
      );

  static AuthResult<Renter> renter(Map<String, dynamic> json) => AuthResult(
        accessToken: json['access_token'],
        refreshToken: json['refresh_token'],
        actor: Renter.fromJson(json['renter']),
      );

  static AuthResult<Rep> rep(Map<String, dynamic> json) => AuthResult(
        accessToken: json['access_token'],
        refreshToken: json['refresh_token'],
        actor: Rep.fromJson(json['rep']),
      );
}
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'api_config.dart';
import 'api_exception.dart';

typedef TokenProvider = Future<String?> Function();
typedef RefreshCallback = Future<bool> Function();

const _timeout = Duration(seconds: 10);

class ApiClient {
  ApiClient({
    required this.getAccessToken,
    required this.onRefreshNeeded,
    this.organizationId,
  });

  final TokenProvider getAccessToken;
  final RefreshCallback onRefreshNeeded;
  final String? organizationId;

  Future<bool>? _refreshInFlight;

    Uri _uri(String path, [Map<String, String>? query]) =>
      Uri.parse('${ApiConfig.baseUrl}$path').replace(queryParameters: query);

  Future<Map<String, String>> _headers() async {
    final token = await getAccessToken();
    final headers = {'Content-Type': 'application/json'};
    if (token != null) headers['Authorization'] = 'Bearer $token';
    if (organizationId != null) headers['X-Organization-ID'] = organizationId!;
    return headers;
  }

  Future<dynamic> get(String path, {Map<String, String>? query}) =>
      _send(() => _headers().then((h) => http.get(_uri(path, query), headers: h)));

  Future<dynamic> post(String path, {Map<String, dynamic>? body}) =>
      _send(() => _headers().then((h) => http.post(_uri(path), headers: h, body: body == null ? null : jsonEncode(body))));

  Future<dynamic> put(String path, {Map<String, dynamic>? body}) =>
      _send(() => _headers().then((h) => http.put(_uri(path), headers: h, body: body == null ? null : jsonEncode(body))));

  Future<void> delete(String path) =>
      _send(() => _headers().then((h) => http.delete(_uri(path), headers: h)));

        Future<dynamic> _send(Future<http.Response> Function() perform) async {
    var response = await perform().timeout(_timeout);
    if (response.statusCode == 401) {
      final refreshed = await _refresh();
      if (refreshed) {
        response = await perform().timeout(_timeout);
      }
    }
    return _decode(response);
  }

  // Deduplicates concurrent refresh attempts: the first caller to hit a 401
  // starts the refresh and stores the Future; any other request that hits a
  // 401 while it's still running awaits that SAME Future instead of firing
  // its own -- otherwise a burst of near-simultaneous requests around token
  // expiry could race multiple refreshes against the same rotating refresh
  // token and lose.
  Future<bool> _refresh() {
    return _refreshInFlight ??= onRefreshNeeded().whenComplete(() {
      _refreshInFlight = null;
    });
  }

  dynamic _decode(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    }
    var message = 'Something went wrong (${response.statusCode})';
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map && decoded['error'] is String) {
        message = decoded['error'] as String;
      }
    } catch (_) {
      // Body wasn't valid JSON -- keep the generic message.
    }
    throw ApiException(message, statusCode: response.statusCode);
  }

  Future<dynamic> postMultipart(String path, {required List<int> fileBytes, required String fileName, required Map<String, String> fields}) {
    return _send(() async {
      final request = http.MultipartRequest('POST', _uri(path));
      final token = await getAccessToken();
      if (token != null) request.headers['Authorization'] = 'Bearer $token';
      if (organizationId != null) request.headers['X-Organization-ID'] = organizationId!;
      request.fields.addAll(fields);
      request.files.add(http.MultipartFile.fromBytes('file', fileBytes, filename: fileName));
      final streamed = await request.send();
      return http.Response.fromStream(streamed);
    });
  }
}
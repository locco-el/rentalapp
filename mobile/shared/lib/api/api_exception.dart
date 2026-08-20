class ApiException implements Exception {
  final int? statusCode; // null for a network-level failure (no response at all)
  final String message;  // the backend's {"error": "..."} string when available

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}
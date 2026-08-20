class Organization {
  final String id;
  final String name;
  final String currency;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const Organization({
    required this.id,
    required this.name,
    required this.currency,
    required this.createdAt,
    this.deletedAt,
  });

  factory Organization.fromJson(Map<String, dynamic> json) => Organization(
        id: json['id'],
        name: json['name'],
        currency: json['currency'],
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}

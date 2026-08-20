class Property {
  final String id;
  final String organizationId;
  final String name;
  final String addressLine1;
  final String? addressLine2;
  final String city;
  final String? region;
  final String propertyType;
  final int? yearBuilt;
  final String? notes;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const Property({
    required this.id,
    required this.organizationId,
    required this.name,
    required this.addressLine1,
    this.addressLine2,
    required this.city,
    this.region,
    required this.propertyType,
    this.yearBuilt,
    this.notes,
    required this.createdAt,
    this.deletedAt,
  });

  factory Property.fromJson(Map<String, dynamic> json) => Property(
        id: json['id'],
        organizationId: json['organization_id'],
        name: json['name'],
        addressLine1: json['address_line1'],
        addressLine2: json['address_line2'],
        city: json['city'],
        region: json['region'],
        propertyType: json['property_type'],
        yearBuilt: json['year_built'],
        notes: json['notes'],
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}
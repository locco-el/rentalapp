import 'package:decimal/decimal.dart';

class Unit {
  final String id;
  final String organizationId;
  final String propertyId;
  final String unitLabel;
  final int? bedrooms;
  final Decimal? bathrooms;
  final int? squareFeet;
  final String status;
  final Decimal baseRentAmount;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const Unit({
    required this.id,
    required this.organizationId,
    required this.propertyId,
    required this.unitLabel,
    this.bedrooms,
    this.bathrooms,
    this.squareFeet,
    required this.status,
    required this.baseRentAmount,
    required this.createdAt,
    this.deletedAt,
  });

  factory Unit.fromJson(Map<String, dynamic> json) => Unit(
        id: json['id'],
        organizationId: json['organization_id'],
        propertyId: json['property_id'],
        unitLabel: json['unit_label'],
        bedrooms: json['bedrooms'],
        bathrooms: json['bathrooms'] == null ? null : Decimal.parse(json['bathrooms']),
        squareFeet: json['square_feet'],
        status: json['status'],
        baseRentAmount: Decimal.parse(json['base_rent_amount']),
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}
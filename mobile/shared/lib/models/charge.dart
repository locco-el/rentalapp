import 'package:decimal/decimal.dart';

class Charge {
  final String id;
  final String organizationId;
  final String leaseId;
  final String category;
  final String description;
  final Decimal amount;
  final DateTime dueDate;
  final String status;
  final String createdBy;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const Charge({
    required this.id,
    required this.organizationId,
    required this.leaseId,
    required this.category,
    required this.description,
    required this.amount,
    required this.dueDate,
    required this.status,
    required this.createdBy,
    required this.createdAt,
    this.deletedAt,
  });

  factory Charge.fromJson(Map<String, dynamic> json) => Charge(
        id: json['id'],
        organizationId: json['organization_id'],
        leaseId: json['lease_id'],
        category: json['category'],
        description: json['description'],
        amount: Decimal.parse(json['amount']),
        dueDate: DateTime.parse(json['due_date']),
        status: json['status'],
        createdBy: json['created_by'],
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}
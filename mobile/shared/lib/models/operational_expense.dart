import 'package:decimal/decimal.dart';

class OperationalExpense {
  final String id;
  final String organizationId;
  final String propertyId;
  final String category;
  final String description;
  final Decimal amount;
  final DateTime expenseDate;
  final String recordedByType;
  final String recordedById;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const OperationalExpense({
    required this.id,
    required this.organizationId,
    required this.propertyId,
    required this.category,
    required this.description,
    required this.amount,
    required this.expenseDate,
    required this.recordedByType,
    required this.recordedById,
    required this.createdAt,
    this.deletedAt,
  });

  factory OperationalExpense.fromJson(Map<String, dynamic> json) => OperationalExpense(
        id: json['id'],
        organizationId: json['organization_id'],
        propertyId: json['property_id'],
        category: json['category'],
        description: json['description'],
        amount: Decimal.parse(json['amount']),
        expenseDate: DateTime.parse(json['expense_date']),
        recordedByType: json['recorded_by_type'],
        recordedById: json['recorded_by_id'],
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}
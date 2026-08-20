import 'package:decimal/decimal.dart';

class RentInvoice {
  final String id;
  final String organizationId;
  final String leaseId;
  final DateTime periodStart;
  final DateTime periodEnd;
  final DateTime dueDate;
  final Decimal amount;
  final String status;
  final Decimal lateFeeAmount;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const RentInvoice({
    required this.id,
    required this.organizationId,
    required this.leaseId,
    required this.periodStart,
    required this.periodEnd,
    required this.dueDate,
    required this.amount,
    required this.status,
    required this.lateFeeAmount,
    required this.createdAt,
    this.deletedAt,
  });

  factory RentInvoice.fromJson(Map<String, dynamic> json) => RentInvoice(
        id: json['id'],
        organizationId: json['organization_id'],
        leaseId: json['lease_id'],
        periodStart: DateTime.parse(json['period_start']),
        periodEnd: DateTime.parse(json['period_end']),
        dueDate: DateTime.parse(json['due_date']),
        amount: Decimal.parse(json['amount']),
        status: json['status'],
        lateFeeAmount: Decimal.parse(json['late_fee_amount']),
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}
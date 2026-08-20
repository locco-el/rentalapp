import 'package:decimal/decimal.dart';

class Lease {
  final String id;
  final String organizationId;
  final String unitId;
  final DateTime startDate;
  final DateTime? endDate;
  final Decimal rentAmount;
  final Decimal depositAmount;
  final String status;
  final String billingInterval;
  final int? customIntervalDays;
  final String rentDueTiming;
  final int billingAnchorDay;
  final String createdByType;
  final String createdById;
  final String? approvedBy;
  final DateTime? approvedAt;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const Lease({
    required this.id,
    required this.organizationId,
    required this.unitId,
    required this.startDate,
    this.endDate,
    required this.rentAmount,
    required this.depositAmount,
    required this.status,
    required this.billingInterval,
    this.customIntervalDays,
    required this.rentDueTiming,
    required this.billingAnchorDay,
    required this.createdByType,
    required this.createdById,
    this.approvedBy,
    this.approvedAt,
    required this.createdAt,
    this.deletedAt,
  });

  factory Lease.fromJson(Map<String, dynamic> json) => Lease(
        id: json['id'],
        organizationId: json['organization_id'],
        unitId: json['unit_id'],
        startDate: DateTime.parse(json['start_date']),
        endDate: json['end_date'] == null ? null : DateTime.parse(json['end_date']),
        rentAmount: Decimal.parse(json['rent_amount']),
        depositAmount: Decimal.parse(json['deposit_amount']),
        status: json['status'],
        billingInterval: json['billing_interval'],
        customIntervalDays: json['custom_interval_days'],
        rentDueTiming: json['rent_due_timing'],
        billingAnchorDay: json['billing_anchor_day'],
        createdByType: json['created_by_type'],
        createdById: json['created_by_id'],
        approvedBy: json['approved_by'],
        approvedAt: json['approved_at'] == null ? null : DateTime.parse(json['approved_at']),
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}
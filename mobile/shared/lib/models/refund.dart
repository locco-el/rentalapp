import 'package:decimal/decimal.dart';

class Refund {
  final String id;
  final String organizationId;
  final String leaseId;
  final Decimal amount;
  final String reason;
  final String refundMethod;
  final String status;
  final String? voidReason;
  final String recordedBy;
  final DateTime createdAt;
  final DateTime? voidedAt;
  final String? voidedBy;

  const Refund({
    required this.id,
    required this.organizationId,
    required this.leaseId,
    required this.amount,
    required this.reason,
    required this.refundMethod,
    required this.status,
    this.voidReason,
    required this.recordedBy,
    required this.createdAt,
    this.voidedAt,
    this.voidedBy,
  });

  factory Refund.fromJson(Map<String, dynamic> json) => Refund(
        id: json['id'],
        organizationId: json['organization_id'],
        leaseId: json['lease_id'],
        amount: Decimal.parse(json['amount']),
        reason: json['reason'],
        refundMethod: json['refund_method'],
        status: json['status'],
        voidReason: json['void_reason'],
        recordedBy: json['recorded_by'],
        createdAt: DateTime.parse(json['created_at']),
        voidedAt: json['voided_at'] == null ? null : DateTime.parse(json['voided_at']),
        voidedBy: json['voided_by'],
      );
}
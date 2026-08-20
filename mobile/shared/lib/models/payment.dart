import 'package:decimal/decimal.dart';

class Payment {
  final String id;
  final String organizationId;
  final String leaseId;
  final Decimal amount;
  final String paymentMethod;
  final String? mobileMoneyProvider;
  final String? providerReference;
  final String status;
  final String? voidReason;
  final String recordedByType;
  final String recordedById;
  final DateTime createdAt;
  final DateTime? voidedAt;
  final String? voidedBy;

  const Payment({
    required this.id,
    required this.organizationId,
    required this.leaseId,
    required this.amount,
    required this.paymentMethod,
    this.mobileMoneyProvider,
    this.providerReference,
    required this.status,
    this.voidReason,
    required this.recordedByType,
    required this.recordedById,
    required this.createdAt,
    this.voidedAt,
    this.voidedBy,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: json['id'],
        organizationId: json['organization_id'],
        leaseId: json['lease_id'],
        amount: Decimal.parse(json['amount']),
        paymentMethod: json['payment_method'],
        mobileMoneyProvider: json['mobile_money_provider'],
        providerReference: json['provider_reference'],
        status: json['status'],
        voidReason: json['void_reason'],
        recordedByType: json['recorded_by_type'],
        recordedById: json['recorded_by_id'],
        createdAt: DateTime.parse(json['created_at']),
        voidedAt: json['voided_at'] == null ? null : DateTime.parse(json['voided_at']),
        voidedBy: json['voided_by'],
      );
}
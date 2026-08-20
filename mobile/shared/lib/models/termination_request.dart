class TerminationRequest {
  final String id;
  final String organizationId;
  final String leaseId;
  final String renterId;
  final DateTime requestedEndDate;
  final String? reason;
  final String status;
  final String? decidedBy;
  final DateTime? decidedAt;
  final String? decisionNotes;
  final DateTime createdAt;

  const TerminationRequest({
    required this.id,
    required this.organizationId,
    required this.leaseId,
    required this.renterId,
    required this.requestedEndDate,
    this.reason,
    required this.status,
    this.decidedBy,
    this.decidedAt,
    this.decisionNotes,
    required this.createdAt,
  });

  factory TerminationRequest.fromJson(Map<String, dynamic> json) => TerminationRequest(
        id: json['id'],
        organizationId: json['organization_id'],
        leaseId: json['lease_id'],
        renterId: json['renter_id'],
        requestedEndDate: DateTime.parse(json['requested_end_date']),
        reason: json['reason'],
        status: json['status'],
        decidedBy: json['decided_by'],
        decidedAt: json['decided_at'] == null ? null : DateTime.parse(json['decided_at']),
        decisionNotes: json['decision_notes'],
        createdAt: DateTime.parse(json['created_at']),
      );
}
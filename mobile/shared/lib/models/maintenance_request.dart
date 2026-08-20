class MaintenanceRequest {
  final String id;
  final String organizationId;
  final String unitId;
  final String? leaseId;
  final String? renterId;
  final String submittedByType;
  final String submittedById;
  final String title;
  final String description;
  final String priority;
  final String status;
  final String? assignedTo;
  final String? resolutionNotes;
  final DateTime? resolvedAt;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const MaintenanceRequest({
    required this.id,
    required this.organizationId,
    required this.unitId,
    this.leaseId,
    this.renterId,
    required this.submittedByType,
    required this.submittedById,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    this.assignedTo,
    this.resolutionNotes,
    this.resolvedAt,
    required this.createdAt,
    this.deletedAt,
  });

  factory MaintenanceRequest.fromJson(Map<String, dynamic> json) => MaintenanceRequest(
        id: json['id'],
        organizationId: json['organization_id'],
        unitId: json['unit_id'],
        leaseId: json['lease_id'],
        renterId: json['renter_id'],
        submittedByType: json['submitted_by_type'],
        submittedById: json['submitted_by_id'],
        title: json['title'],
        description: json['description'],
        priority: json['priority'],
        status: json['status'],
        assignedTo: json['assigned_to'],
        resolutionNotes: json['resolution_notes'],
        resolvedAt: json['resolved_at'] == null ? null : DateTime.parse(json['resolved_at']),
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}
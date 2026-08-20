class Conversation {
  final String id;
  final String organizationId;
  final String? leaseId;
  final String renterId;
  final String? subject;
  final String createdByType;
  final String createdById;
  final DateTime? lastMessageAt;
  final DateTime createdAt;
  final int? unreadCount;

  const Conversation({
    required this.id,
    required this.organizationId,
    this.leaseId,
    required this.renterId,
    this.subject,
    required this.createdByType,
    required this.createdById,
    this.lastMessageAt,
    required this.createdAt,
    this.unreadCount,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) => Conversation(
        id: json['id'],
        organizationId: json['organization_id'],
        leaseId: json['lease_id'],
        renterId: json['renter_id'],
        subject: json['subject'],
        createdByType: json['created_by_type'],
        createdById: json['created_by_id'],
        lastMessageAt: json['last_message_at'] == null ? null : DateTime.parse(json['last_message_at']),
        createdAt: DateTime.parse(json['created_at']),
        unreadCount: json['unread_count'],
      );
}
class AppNotification {
  final String id;
  final String organizationId;
  final String recipientType;
  final String recipientId;
  final String type;
  final String title;
  final String body;
  final Map<String, dynamic> metadata;
  final DateTime? readAt;
  final DateTime createdAt;

  const AppNotification({
    required this.id,
    required this.organizationId,
    required this.recipientType,
    required this.recipientId,
    required this.type,
    required this.title,
    required this.body,
    required this.metadata,
    this.readAt,
    required this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) => AppNotification(
        id: json['id'],
        organizationId: json['organization_id'],
        recipientType: json['recipient_type'],
        recipientId: json['recipient_id'],
        type: json['type'],
        title: json['title'],
        body: json['body'],
        metadata: json['metadata'] == null ? {} : Map<String, dynamic>.from(json['metadata']),
        readAt: json['read_at'] == null ? null : DateTime.parse(json['read_at']),
        createdAt: DateTime.parse(json['created_at']),
      );
}
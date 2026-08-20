class Message {
  final String id;
  final String conversationId;
  final String senderType;
  final String senderId;
  final String body;
  final DateTime? readAt;
  final DateTime createdAt;

  const Message({
    required this.id,
    required this.conversationId,
    required this.senderType,
    required this.senderId,
    required this.body,
    this.readAt,
    required this.createdAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        id: json['id'],
        conversationId: json['conversation_id'],
        senderType: json['sender_type'],
        senderId: json['sender_id'],
        body: json['body'],
        readAt: json['read_at'] == null ? null : DateTime.parse(json['read_at']),
        createdAt: DateTime.parse(json['created_at']),
      );
}
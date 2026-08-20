class Document {
  final String id;
  final String organizationId;
  final String ownerType;
  final String ownerId;
  final String documentType;
  final String fileName;
  final String contentType;
  final int fileSizeBytes;
  final String storagePath;
  final String uploadedByType;
  final String uploadedById;
  final DateTime createdAt;
  final DateTime? deletedAt;

  const Document({
    required this.id,
    required this.organizationId,
    required this.ownerType,
    required this.ownerId,
    required this.documentType,
    required this.fileName,
    required this.contentType,
    required this.fileSizeBytes,
    required this.storagePath,
    required this.uploadedByType,
    required this.uploadedById,
    required this.createdAt,
    this.deletedAt,
  });

  factory Document.fromJson(Map<String, dynamic> json) => Document(
        id: json['id'],
        organizationId: json['organization_id'],
        ownerType: json['owner_type'],
        ownerId: json['owner_id'],
        documentType: json['document_type'],
        fileName: json['file_name'],
        contentType: json['content_type'],
        fileSizeBytes: json['file_size_bytes'],
        storagePath: json['storage_path'],
        uploadedByType: json['uploaded_by_type'],
        uploadedById: json['uploaded_by_id'],
        createdAt: DateTime.parse(json['created_at']),
        deletedAt: json['deleted_at'] == null ? null : DateTime.parse(json['deleted_at']),
      );
}
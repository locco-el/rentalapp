class Renter {
  final String id;
  final String organizationId;
  final String fullName;
  final String? email;
  final String? phone;
  final String inviteStatus;

  const Renter({
    required this.id,
    required this.organizationId,
    required this.fullName,
    this.email,
    this.phone,
    required this.inviteStatus,
  });

  factory Renter.fromJson(Map<String, dynamic> json) => Renter(
        id: json['id'],
        organizationId: json['organization_id'],
        fullName: json['full_name'],
        email: json['email'],
        phone: json['phone'],
        inviteStatus: json['invite_status'],
      );
}
class StaffUser {
  final String id;
  final String organizationId;
  final String fullName;
  final String? email;
  final String? phone;
  final String role;

  const StaffUser({
    required this.id,
    required this.organizationId,
    required this.fullName,
    this.email,
    this.phone,
    required this.role,
  });

  factory StaffUser.fromJson(Map<String, dynamic> json) => StaffUser(
        id: json['id'],
        organizationId: json['organization_id'],
        fullName: json['full_name'],
        email: json['email'],
        phone: json['phone'],
        role: json['role'],
      );
}
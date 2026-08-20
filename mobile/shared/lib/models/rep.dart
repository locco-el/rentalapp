class Rep {
  final String id;
  final String fullName;
  final String? email;
  final String? phone;
  final String inviteStatus;

  const Rep({
    required this.id,
    required this.fullName,
    this.email,
    this.phone,
    required this.inviteStatus,
  });

  factory Rep.fromJson(Map<String, dynamic> json) => Rep(
        id: json['id'],
        fullName: json['full_name'],
        email: json['email'],
        phone: json['phone'],
        inviteStatus: json['invite_status'],
      );
}
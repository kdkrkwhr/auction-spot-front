class UserMe {
  final int id;
  final String email;
  final String nickname;
  final String? profileImage;
  final String? dongName;
  final String status;
  final DateTime? suspensionUntil;

  const UserMe({
    required this.id,
    required this.email,
    required this.nickname,
    this.profileImage,
    this.dongName,
    required this.status,
    this.suspensionUntil,
  });

  factory UserMe.fromJson(Map<String, dynamic> json) => UserMe(
        id: (json['id'] as num).toInt(),
        email: json['email'] as String,
        nickname: json['nickname'] as String,
        profileImage: json['profileImage'] as String?,
        dongName: json['dongName'] as String?,
        status: (json['status'] as String?) ?? 'active',
        suspensionUntil: json['suspensionUntil'] != null
            ? DateTime.tryParse(json['suspensionUntil'] as String)
            : null,
      );
}

class LocationUpdate {
  final String dongCode;
  final String dongName;

  const LocationUpdate({required this.dongCode, required this.dongName});

  factory LocationUpdate.fromJson(Map<String, dynamic> json) => LocationUpdate(
        dongCode: json['dongCode'] as String,
        dongName: json['dongName'] as String,
      );
}

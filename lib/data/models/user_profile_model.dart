class UserProfile {
  final String fullName;
  final String phone;
  final String district;
  final String primaryCrop;
  final String password;

  const UserProfile({
    required this.fullName,
    required this.phone,
    required this.district,
    required this.primaryCrop,
    required this.password,
  });

  UserProfile copyWith({
    String? fullName,
    String? phone,
    String? district,
    String? primaryCrop,
    String? password,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      district: district ?? this.district,
      primaryCrop: primaryCrop ?? this.primaryCrop,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'phone': phone,
        'district': district,
        'primaryCrop': primaryCrop,
        'password': password,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        fullName: json['fullName'] ?? '',
        phone: json['phone'] ?? '',
        district: json['district'] ?? 'Dhaka',
        primaryCrop: json['primaryCrop'] ?? 'Rice',
        password: json['password'] ?? '',
      );
}

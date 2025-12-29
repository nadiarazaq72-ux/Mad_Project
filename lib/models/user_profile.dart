import 'dart:convert';

class UserProfile {
  final String email;
  String name;
  String? phone;
  String? avatarBase64; // store image as base64 for cross-platform simplicity
  bool isAdmin;

  UserProfile({
    required this.email,
    required this.name,
    this.phone,
    this.avatarBase64,
    this.isAdmin = false,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'name': name,
        'phone': phone,
        'avatarBase64': avatarBase64,
        'isAdmin': isAdmin,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        email: json['email'] as String,
        name: json['name'] as String? ?? '',
        phone: json['phone'] as String?,
        avatarBase64: json['avatarBase64'] as String?,
        isAdmin: json['isAdmin'] as bool? ?? false,
      );

  String toRawJson() => jsonEncode(toJson());

  factory UserProfile.fromRawJson(String s) => UserProfile.fromJson(jsonDecode(s) as Map<String, dynamic>);
}

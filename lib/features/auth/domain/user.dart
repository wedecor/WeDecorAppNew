import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

enum UserRole {
  admin,
  staff,
}

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String email,
    @JsonKey(fromJson: _roleFromJson, toJson: _roleToJson)
    required UserRole role,
    String? displayName,
    String? photoUrl,
    @Default(false) bool isEmailVerified,
    DateTime? createdAt,
    DateTime? lastLoginAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  const User._();

  bool get isAdmin => role == UserRole.admin;
  bool get isStaff => role == UserRole.staff;
}

UserRole _roleFromJson(String role) {
  switch (role) {
    case 'admin':
      return UserRole.admin;
    case 'staff':
      return UserRole.staff;
    default:
      return UserRole.staff; // Default to staff for safety
  }
}

String _roleToJson(UserRole role) {
  switch (role) {
    case UserRole.admin:
      return 'admin';
    case UserRole.staff:
      return 'staff';
  }
}

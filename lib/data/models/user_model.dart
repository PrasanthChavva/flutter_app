import '../../domain/entities/user.dart';

class UserModel {
  final String id;
  final String email;
  final String? name;
  final bool isEmailVerified;

  const UserModel({
    required this.id,
    required this.email,
    required this.isEmailVerified,
    this.name,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String?,
      isEmailVerified: json['isEmailVerified'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'isEmailVerified': isEmailVerified,
    };
  }

  User toEntity() {
    return User(
      id: id,
      email: email,
      name: name,
      isEmailVerified: isEmailVerified,
    );
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      name: user.name,
      isEmailVerified: user.isEmailVerified,
    );
  }
}

class User {
  final String id;
  final String email;
  final String? name;
  final bool isEmailVerified;

  const User({
    required this.id,
    required this.email,
    required this.isEmailVerified,
    this.name,
  });

  String get displayName {
    if (name == null || name!.trim().isEmpty) {
      return email;
    }

    return '$name <$email>';
  }
}

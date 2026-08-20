import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> signup({
    required String name,
    required String email,
    required String password,
  });

  Future<User> login({required String email, required String password});

  Future<void> logout();

  Future<void> sendEmailVerification();

  Future<void> sendPasswordResetEmail({required String email});

  Future<void> reloadCurrentUser();

  User? getCurrentUser();

  Stream<User?> userChanges();
}

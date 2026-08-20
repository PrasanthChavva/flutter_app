import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/firebase_auth_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource dataSource;

  AuthRepositoryImpl({required this.dataSource});

  User _mapUser(firebase_auth.User firebaseUser) {
    return User(
      id: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      name: firebaseUser.displayName,
      isEmailVerified: firebaseUser.emailVerified,
    );
  }

  @override
  Future<User> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    final firebaseUser = await dataSource.signup(
      name: name,
      email: email,
      password: password,
    );

    return _mapUser(firebaseUser);
  }

  @override
  Future<User> login({required String email, required String password}) async {
    final firebaseUser = await dataSource.login(
      email: email,
      password: password,
    );

    return _mapUser(firebaseUser);
  }

  @override
  Future<void> logout() {
    return dataSource.logout();
  }

  @override
  Future<void> sendEmailVerification() {
    return dataSource.sendEmailVerification();
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) {
    return dataSource.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> reloadCurrentUser() {
    return dataSource.reloadCurrentUser();
  }

  @override
  User? getCurrentUser() {
    final firebaseUser = dataSource.getCurrentUser();

    if (firebaseUser == null) {
      return null;
    }

    return _mapUser(firebaseUser);
  }

  @override
  Stream<User?> userChanges() {
    return dataSource.userChanges().map((firebaseUser) {
      if (firebaseUser == null) {
        return null;
      }

      return _mapUser(firebaseUser);
    });
  }
}

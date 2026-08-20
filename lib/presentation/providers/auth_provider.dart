import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/remote/firebase_auth_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

final firebaseAuthProvider = Provider<firebase_auth.FirebaseAuth>((ref) {
  return firebase_auth.FirebaseAuth.instance;
});

final firebaseAuthDataSourceProvider = Provider<FirebaseAuthDataSource>((ref) {
  return FirebaseAuthDataSourceImpl(
    firebaseAuth: ref.read(firebaseAuthProvider),
  );
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    dataSource: ref.read(firebaseAuthDataSourceProvider),
  );
});

class AuthNotifier extends AsyncNotifier<User?> {
  AuthRepository get _repository {
    return ref.read(authRepositoryProvider);
  }

  @override
  Future<User?> build() async {
    return _repository.getCurrentUser();
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading<User?>();

    state = await AsyncValue.guard(() async {
      return _repository.signup(name: name, email: email, password: password);
    });
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading<User?>();

    state = await AsyncValue.guard(() async {
      return _repository.login(email: email, password: password);
    });
  }

  Future<void> logout() async {
    state = const AsyncLoading<User?>();

    state = await AsyncValue.guard(() async {
      await _repository.logout();
      return null;
    });
  }

  Future<void> reloadCurrentUser() async {
    state = const AsyncLoading<User?>();

    state = await AsyncValue.guard(() async {
      await _repository.reloadCurrentUser();

      return _repository.getCurrentUser();
    });
  }

  Future<void> sendEmailVerification() async {
    await _repository.sendEmailVerification();
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    await _repository.sendPasswordResetEmail(email: email);
  }
}

final authProvider = AsyncNotifierProvider<AuthNotifier, User?>(
  AuthNotifier.new,
);

final firebaseUserChangesProvider = StreamProvider<User?>((ref) {
  return ref.read(authRepositoryProvider).userChanges();
});

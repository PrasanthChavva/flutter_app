import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

abstract class FirebaseAuthDataSource {
  Future<firebase_auth.User> signup({
    required String name,
    required String email,
    required String password,
  });

  Future<firebase_auth.User> login({
    required String email,
    required String password,
  });

  Future<void> logout();

  firebase_auth.User? getCurrentUser();
}

class FirebaseAuthDataSourceImpl implements FirebaseAuthDataSource {
  final firebase_auth.FirebaseAuth firebaseAuth;

  FirebaseAuthDataSourceImpl({required this.firebaseAuth});

  @override
  Future<firebase_auth.User> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    final firebase_auth.UserCredential credential = await firebaseAuth
        .createUserWithEmailAndPassword(email: email, password: password);

    final firebase_auth.User? user = credential.user;

    if (user == null) {
      throw Exception('User creation failed.');
    }

    await user.updateDisplayName(name);

    await user.reload();

    final firebase_auth.User? updatedUser = firebaseAuth.currentUser;

    if (updatedUser == null) {
      throw Exception('Unable to load created user.');
    }

    return updatedUser;
  }

  @override
  Future<firebase_auth.User> login({
    required String email,
    required String password,
  }) async {
    final firebase_auth.UserCredential credential = await firebaseAuth
        .signInWithEmailAndPassword(email: email, password: password);

    final firebase_auth.User? user = credential.user;

    if (user == null) {
      throw Exception('Login failed.');
    }

    return user;
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

  @override
  firebase_auth.User? getCurrentUser() {
    return firebaseAuth.currentUser;
  }
}

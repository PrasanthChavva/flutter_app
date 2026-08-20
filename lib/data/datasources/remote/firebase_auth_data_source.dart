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

  Future<void> sendEmailVerification();

  Future<void> sendPasswordResetEmail({required String email});

  Future<void> reloadCurrentUser();

  firebase_auth.User? getCurrentUser();

  Stream<firebase_auth.User?> userChanges();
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
      throw Exception('Unable to create account.');
    }

    await user.updateDisplayName(name);

    await user.sendEmailVerification();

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

    await user.reload();

    return firebaseAuth.currentUser ?? user;
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

  @override
  Future<void> sendEmailVerification() async {
    final firebase_auth.User? user = firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('No logged-in user found.');
    }

    if (user.emailVerified) {
      return;
    }

    await user.sendEmailVerification();
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    await firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> reloadCurrentUser() async {
    final firebase_auth.User? user = firebaseAuth.currentUser;

    if (user == null) {
      return;
    }

    await user.reload();
  }

  @override
  firebase_auth.User? getCurrentUser() {
    return firebaseAuth.currentUser;
  }

  @override
  Stream<firebase_auth.User?> userChanges() {
    return firebaseAuth.userChanges();
  }
}

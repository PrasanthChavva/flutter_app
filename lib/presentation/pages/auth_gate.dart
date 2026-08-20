import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import 'email_verification_page.dart';
import 'home_page.dart';
import 'login_page.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(firebaseUserChangesProvider);

    return authState.when(
      loading: () {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },

      error: (error, stackTrace) {
        return Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Authentication error:\n$error',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      },

      data: (user) {
        if (user == null) {
          return const LoginPage();
        }

        if (!user.isEmailVerified) {
          return const EmailVerificationPage();
        }

        return const HomePage();
      },
    );
  }
}

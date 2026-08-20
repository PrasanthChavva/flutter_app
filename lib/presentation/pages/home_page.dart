import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import '../widgets/full_width_button.dart';
import '../widgets/vertical_space.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firebaseUserState = ref.watch(firebaseUserChangesProvider);

    return firebaseUserState.when(
      loading: () {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },

      error: (error, stackTrace) {
        return Scaffold(body: Center(child: Text('Error: $error')));
      },

      data: (user) {
        if (user == null) {
          return const SizedBox.shrink();
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Home'),
            centerTitle: true,
            automaticallyImplyLeading: false,
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(Icons.verified_user, size: 90, color: Colors.green),

                const VerticalSpace(height: 20),

                Text(
                  'Welcome, ${user.name ?? 'User'}!',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const VerticalSpace(height: 15),

                Text(user.email, style: const TextStyle(fontSize: 18)),

                const VerticalSpace(height: 15),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.verified, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Email Verified'),
                  ],
                ),

                const VerticalSpace(height: 40),

                FullWidthButton(
                  text: 'Logout',
                  icon: Icons.logout,
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  onPressed: () async {
                    await ref.read(authProvider.notifier).logout();

                    // No Navigator.
                    // AuthGate displays LoginPage.
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

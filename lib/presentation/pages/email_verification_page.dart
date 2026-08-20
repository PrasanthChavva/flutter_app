import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import '../widgets/full_width_button.dart';
import '../widgets/vertical_space.dart';

class EmailVerificationPage extends ConsumerWidget {
  const EmailVerificationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify Email'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.mark_email_unread_outlined,
              size: 90,
              color: Colors.green,
            ),

            const VerticalSpace(height: 20),

            const Text(
              'Verify Your Email',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const VerticalSpace(height: 15),

            Text(authState.value?.email ?? ''),

            const VerticalSpace(height: 20),

            const Text(
              'Open your verification email and click the verification link. Then return here.',
              textAlign: TextAlign.center,
            ),

            const VerticalSpace(height: 30),

            FullWidthButton(
              text: 'I Have Verified',
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              onPressed: () async {
                await ref.read(authProvider.notifier).reloadCurrentUser();

                if (!context.mounted) {
                  return;
                }

                final state = ref.read(authProvider);

                final user = state.value;

                if (user == null || !user.isEmailVerified) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Email is not verified yet.')),
                  );
                }

                // If verified:
                // userChanges() rebuilds AuthGate
                // and HomePage appears.
              },
            ),

            const VerticalSpace(height: 15),

            TextButton(
              onPressed: () async {
                try {
                  await ref.read(authProvider.notifier).sendEmailVerification();

                  if (!context.mounted) {
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Verification email sent.')),
                  );
                } catch (error) {
                  if (!context.mounted) {
                    return;
                  }

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('$error')));
                }
              },
              child: const Text('Resend Email'),
            ),

            TextButton(
              onPressed: () async {
                await ref.read(authProvider.notifier).logout();

                // AuthGate automatically
                // changes to LoginPage.
              },
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}

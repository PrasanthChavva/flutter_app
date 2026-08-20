import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/full_width_button.dart';
import '../widgets/vertical_space.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() {
    return _ForgotPasswordPageState();
  }
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  bool isSending = false;

  @override
  void dispose() {
    emailController.dispose();

    super.dispose();
  }

  Future<void> sendResetEmail() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isSending = true;
    });

    try {
      await ref
          .read(authProvider.notifier)
          .sendPasswordResetEmail(email: emailController.text.trim());

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password reset email sent.'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to send reset email: $error'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const VerticalSpace(height: 40),

                const Icon(Icons.lock_reset, size: 80, color: Colors.green),

                const VerticalSpace(height: 20),

                const Text(
                  'Reset Password',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const VerticalSpace(height: 10),

                const Text(
                  'Enter your registered email address.',
                  textAlign: TextAlign.center,
                ),

                const VerticalSpace(height: 30),

                CustomTextField(
                  controller: emailController,
                  labelText: 'Email',
                  hintText: 'Enter email',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    final email = value?.trim() ?? '';

                    if (email.isEmpty) {
                      return 'Please enter email';
                    }

                    if (!email.contains('@')) {
                      return 'Enter valid email';
                    }

                    return null;
                  },
                ),

                const VerticalSpace(height: 25),

                if (isSending) const CircularProgressIndicator(),

                if (isSending) const VerticalSpace(height: 20),

                FullWidthButton(
                  text: isSending ? 'Sending...' : 'Send Reset Email',
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  onPressed: isSending ? null : sendResetEmail,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

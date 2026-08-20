import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/full_width_button.dart';
import '../widgets/vertical_space.dart';

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<SignupPage> createState() {
    return _SignupPageState();
  }
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  Future<void> signup() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));

      return;
    }

    await ref
        .read(authProvider.notifier)
        .signup(
          name: nameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text,
        );

    if (!mounted) {
      return;
    }

    final authState = ref.read(authProvider);

    if (authState.hasError) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('Signup failed: ${authState.error}'),
            backgroundColor: Colors.red,
          ),
        );

      return;
    }

    // Close Signup route.
    // AuthGate will display verification/home.
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    final bool isLoading = authState.isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const VerticalSpace(height: 30),

              CustomTextField(
                controller: nameController,
                labelText: 'Name',
                hintText: 'Enter name',
                prefixIcon: Icons.person_outline,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter name';
                  }

                  return null;
                },
              ),

              const VerticalSpace(height: 20),

              CustomTextField(
                controller: emailController,
                labelText: 'Email',
                hintText: 'Enter email',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  final email = value?.trim() ?? '';

                  if (email.isEmpty) {
                    return 'Enter email';
                  }

                  if (!email.contains('@')) {
                    return 'Enter valid email';
                  }

                  return null;
                },
              ),

              const VerticalSpace(height: 20),

              CustomTextField(
                controller: passwordController,
                labelText: 'Password',
                hintText: 'Minimum 6 characters',
                prefixIcon: Icons.lock_outline,
                obscureText: isPasswordHidden,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Minimum 6 characters';
                  }

                  return null;
                },
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isPasswordHidden = !isPasswordHidden;
                    });
                  },
                  icon: Icon(
                    isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),

              const VerticalSpace(height: 20),

              CustomTextField(
                controller: confirmPasswordController,
                labelText: 'Confirm Password',
                hintText: 'Enter password again',
                prefixIcon: Icons.lock_reset,
                obscureText: isConfirmPasswordHidden,
                validator: (value) {
                  if (value != passwordController.text) {
                    return 'Passwords do not match';
                  }

                  return null;
                },
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isConfirmPasswordHidden = !isConfirmPasswordHidden;
                    });
                  },
                  icon: Icon(
                    isConfirmPasswordHidden
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
              ),

              const VerticalSpace(height: 25),

              if (isLoading) const CircularProgressIndicator(),

              const VerticalSpace(height: 20),

              FullWidthButton(
                text: isLoading ? 'Creating...' : 'Create Account',
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                onPressed: isLoading ? null : signup,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

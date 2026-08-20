import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/full_width_button.dart';
import '../widgets/vertical_space.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() {
    return _LoginPageState();
  }
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool isPasswordHidden = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    await ref
        .read(authProvider.notifier)
        .login(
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
            content: Text('Login failed: ${authState.error}'),
            backgroundColor: Colors.red,
          ),
        );
    }

    // NO NAVIGATION HERE.
    // AuthGate reacts to Firebase userChanges().
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    final bool isLoading = authState.isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Login'), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const VerticalSpace(height: 40),

                const Icon(Icons.lock, size: 80, color: Colors.green),

                const VerticalSpace(height: 20),

                const Text(
                  'Welcome Back',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),

                const VerticalSpace(height: 30),

                CustomTextField(
                  controller: emailController,
                  labelText: 'Email',
                  hintText: 'Enter email',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    final String email = value?.trim() ?? '';

                    if (email.isEmpty) {
                      return 'Please enter email';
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
                  hintText: 'Enter password',
                  prefixIcon: Icons.lock_outline,
                  obscureText: isPasswordHidden,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter password';
                    }

                    return null;
                  },
                  onFieldSubmitted: (_) {
                    if (!isLoading) {
                      login();
                    }
                  },
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordHidden = !isPasswordHidden;
                      });
                    },
                    icon: Icon(
                      isPasswordHidden
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.forgotPassword,
                            );
                          },
                    child: const Text('Forgot Password?'),
                  ),
                ),

                if (isLoading) const CircularProgressIndicator(),

                const VerticalSpace(height: 20),

                FullWidthButton(
                  text: isLoading ? 'Logging in...' : 'Login',
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  onPressed: isLoading ? null : login,
                ),

                const VerticalSpace(height: 15),

                TextButton(
                  onPressed: isLoading
                      ? null
                      : () {
                          Navigator.pushNamed(context, AppRoutes.signup);
                        },
                  child: const Text("Don't have an account? Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

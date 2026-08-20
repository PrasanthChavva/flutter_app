// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../providers/auth_provider.dart';
// import '../routes/app_routes.dart';

// class SplashPage extends ConsumerStatefulWidget {
//   const SplashPage({super.key});

//   @override
//   ConsumerState<SplashPage> createState() {
//     return _SplashPageState();
//   }
// }

// class _SplashPageState extends ConsumerState<SplashPage> {
//   @override
//   void initState() {
//     super.initState();

//     Future.microtask(checkAuthentication);
//   }

//   Future<void> checkAuthentication() async {
//     final user = await ref.read(authProvider.future);

//     if (!mounted) {
//       return;
//     }

//     if (user == null) {
//       Navigator.pushReplacementNamed(context, AppRoutes.login);

//       return;
//     }

//     if (!user.isEmailVerified) {
//       Navigator.pushReplacementNamed(context, AppRoutes.verifyEmail);

//       return;
//     }

//     Navigator.pushReplacementNamed(context, AppRoutes.home);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             FlutterLogo(size: 90),
//             SizedBox(height: 24),
//             CircularProgressIndicator(),
//             SizedBox(height: 16),
//             Text('Checking authentication...'),
//           ],
//         ),
//       ),
//     );
//   }
// }

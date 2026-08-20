import 'package:flutter/material.dart';

import '../pages/about_page.dart';
import '../pages/forgot_password_page.dart';
import '../pages/privacy_page.dart';
import '../pages/signup_page.dart';

import 'app_routes.dart';

class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.signup:
        return MaterialPageRoute<void>(
          builder: (_) {
            return const SignupPage();
          },
        );

      case AppRoutes.forgotPassword:
        return MaterialPageRoute<void>(
          builder: (_) {
            return const ForgotPasswordPage();
          },
        );

      case AppRoutes.about:
        return MaterialPageRoute<void>(
          builder: (_) {
            return const AboutPage();
          },
        );

      case AppRoutes.privacy:
        return MaterialPageRoute<void>(
          builder: (_) {
            return const PrivacyPage();
          },
        );

      default:
        return MaterialPageRoute<void>(
          builder: (_) {
            return const Scaffold(body: Center(child: Text('Page not found')));
          },
        );
    }
  }
}
// import 'package:flutter/material.dart';

// import '../pages/about_page.dart';
// import '../pages/home_page.dart';
// import '../pages/login_page.dart';
// import '../pages/privacy_page.dart';
// import '../pages/splash_page.dart';
// import '../pages/signup_page.dart';
// import '../pages/email_verification_page.dart';
// import '../pages/forgot_password_page.dart';
// import 'app_routes.dart';

// class RouteGenerator {
//   RouteGenerator._();

//   static Route<dynamic> generateRoute(RouteSettings settings) {
//     switch (settings.name) {
//       case AppRoutes.splash:
//         return MaterialPageRoute<void>(
//           builder: (context) {
//             return const SplashPage();
//           },
//           settings: settings,
//         );

//       case AppRoutes.login:
//         return MaterialPageRoute<void>(
//           builder: (context) {
//             return const LoginPage();
//           },
//           settings: settings,
//         );
//       case AppRoutes.verifyEmail:
//         return MaterialPageRoute<void>(
//           builder: (_) {
//             return const EmailVerificationPage();
//           },
//         );

//       case AppRoutes.forgotPassword:
//         return MaterialPageRoute<void>(
//           builder: (_) {
//             return const ForgotPasswordPage();
//           },
//         );
//       case AppRoutes.signup:
//         return MaterialPageRoute<void>(builder: (_) => const SignupPage());
//       case AppRoutes.home:
//         return MaterialPageRoute<void>(
//           builder: (context) {
//             return const HomePage();
//           },
//           settings: settings,
//         );

//       case AppRoutes.about:
//         return MaterialPageRoute<void>(
//           builder: (context) {
//             return const AboutPage();
//           },
//           settings: settings,
//         );

//       case AppRoutes.privacy:
//         return MaterialPageRoute<void>(
//           builder: (context) {
//             return const PrivacyPage();
//           },
//           settings: settings,
//         );

//       default:
//         return MaterialPageRoute<void>(
//           builder: (context) {
//             return const UnknownRoutePage();
//           },
//           settings: settings,
//         );
//     }
//   }
// }

// class UnknownRoutePage extends StatelessWidget {
//   const UnknownRoutePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Page Not Found')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.pushNamedAndRemoveUntil(
//               context,
//               AppRoutes.login,
//               (route) => false,
//             );
//           },
//           child: const Text('Go to Login'),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          'This application is '
          'created for Flutter '
          'Clean Architecture '
          'learning purposes.',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

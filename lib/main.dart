import 'package:flutter/material.dart';
import 'login_fragment.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Your App',
      theme: ThemeData(
        // Define your app's theme here
        scaffoldBackgroundColor: const Color(0xFF151637),
        // Other theme configurations...
      ),
      home: LoginFragment(), // Set the initial fragment to the login fragment
    );
  }
}
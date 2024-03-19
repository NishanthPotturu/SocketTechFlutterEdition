import 'package:flutter/material.dart';

//Will finish this once API is set up

class ForgotPwFragment extends StatelessWidget {
  const ForgotPwFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forgot Password'),
      ),
      body: const Center(
        child: Text(
          'Forgot Password',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class ForgotPwFragment extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Forgot Password'),
      ),
      body: Center(
        child: Text(
          'Forgot Password',
          style: TextStyle(color: Colors.white), // Set text color to white
        ),
      ),
    );
  }
}
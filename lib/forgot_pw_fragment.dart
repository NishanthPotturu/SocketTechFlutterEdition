//Again, not a high priority after talking to the professor, will eventually be used to send an email request to change password to the user, very simple on my end
//more complex on the API end

import 'package:flutter/material.dart';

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
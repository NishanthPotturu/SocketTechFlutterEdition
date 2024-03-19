import 'package:flutter/material.dart';

class UserPageFragment extends StatelessWidget {
  const UserPageFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Page'),
      ),
      body: const Center(
        child: Text(
          'User Page',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
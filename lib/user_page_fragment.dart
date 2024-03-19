import 'package:flutter/material.dart';

class UserPageFragment extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Page'),
      ),
      body: Center(
        child: Text(
          'User Page',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
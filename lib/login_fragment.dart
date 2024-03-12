import 'package:flutter/material.dart';
import 'forgot_pw_fragment.dart';
import 'new_user_fragment.dart';
import 'plug_hub_fragment.dart';

class LoginFragment extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Define the correct credentials
  static const String correctUsername = 'user';
  static const String correctPassword = 'pass';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/stImage.png',
                width: 350,
                height: 200,
              ),
              TextField(
                controller: usernameController,
                style: TextStyle(color: Colors.white), // Set text color to white
                decoration: InputDecoration(
                  hintText: 'Username',
                  hintStyle: TextStyle(color: Colors.white70), // Set hint text color to a lighter shade of white
                ),
              ),
              TextField(
                controller: passwordController,
                style: TextStyle(color: Colors.white), // Set text color to white
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Password',
                  hintStyle: TextStyle(color: Colors.white70), // Set hint text color to a lighter shade of white
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  // Retrieve entered username and password
                  String enteredUsername = usernameController.text.trim();
                  String enteredPassword = passwordController.text.trim();

                  // Check if entered credentials match the correct ones
                  if (enteredUsername == correctUsername && enteredPassword == correctPassword) {
                    // Navigate to the PlugHubFragment if credentials are correct
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PlugHubFragment()),
                    );
                  } else {
                    // Display error message if credentials are incorrect
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Incorrect username or password'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: Text('Login'),
              ),
              SizedBox(height: 10), // Add space between login button and new user/forgot password buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      // Navigate to the NewUserFragment
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => NewUserFragment()),
                      );
                    },
                    child: Text(
                      'New User?',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  SizedBox(width: 20), // Add space between buttons
                  TextButton(
                    onPressed: () {
                      // Navigate to the ForgotPwFragment
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ForgotPwFragment()),
                      );
                    },
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
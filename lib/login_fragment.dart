//This fragment is very rudimentary right now, was not a top focus, eventually will be used to call from the database if the username and password are valid
//and then import all the data of the registered plugs to the user from the database

//As of now, hardcoded to allow in an account with the username User and password Pass

import 'package:flut_test/getting_started_fragment.dart';
import 'package:flutter/material.dart';
import 'forgot_pw_fragment.dart';
import 'new_user_fragment.dart';
import 'plug_hub_fragment.dart';

class LoginFragment extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  static const String correctUsername = 'user';
  static const String correctPassword = 'pass';

  LoginFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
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
                style: const TextStyle(color: Colors.white), // Set text color to white
                decoration: const InputDecoration(
                  hintText: 'Username',
                  hintStyle: TextStyle(color: Colors.white60),
                ),
              ),
              TextField(
                controller: passwordController,
                style: const TextStyle(color: Colors.white), // Set text color to white
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Password',
                  hintStyle: TextStyle(color: Colors.white60),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  // Retrieve entered username and password
                  String enteredUsername = usernameController.text.trim();
                  String enteredPassword = passwordController.text.trim();

                  // Check correctness of username (change correctUsername and pw to access api later)
                  if (enteredUsername == correctUsername && enteredPassword == correctPassword) {
                    // push to plug hub if pass
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PlugHubFragment()),
                    );
                  } else {
                    // show error if error
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Incorrect username or password'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: const Text('Login'),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      // Push to New User if clicked
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const NewUserFragment()),
                      );
                    },
                    child: const Text(
                      'New User?',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 11),
                  TextButton(
                    onPressed: () {
                      // Push to ForgotPW if clicked
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ForgotPwFragment()),
                      );
                    },
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextButton(
                    onPressed: () {
                      // Push to ForgotPW if clicked
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const GettingStartedFragment()),
                      );
                    },
                    child: const Text(
                      'Getting Started?',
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
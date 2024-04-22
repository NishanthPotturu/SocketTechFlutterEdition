//register new users
//This fragment is very rudimentary right now, was not a top focus, eventually will be used to call from an API if the username is a valid email address
//Will then add to the database and pull from the database to validate username and password

import 'package:flutter/material.dart';

class NewUserFragment extends StatefulWidget {
  const NewUserFragment({super.key});

  @override
  _NewUserFragmentState createState() => _NewUserFragmentState();
}

class _NewUserFragmentState extends State<NewUserFragment> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isPasswordValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New User'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TextField(
                  controller: emailController,
                  style: const TextStyle(color: Colors.white), // Set text color to white
                  decoration: const InputDecoration(
                    hintText: 'Enter Email',
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TextField(
                  controller: passwordController,
                  style: const TextStyle(color: Colors.white), // Set text color to white
                  decoration: const InputDecoration(
                    hintText: 'Enter Password (Must Contain Uppercase and Number)',
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TextField(
                  controller: confirmPasswordController,
                  style: const TextStyle(color: Colors.white), // Set text color to white
                  decoration: const InputDecoration(
                    hintText: 'Confirm Password (Must Match Previous Box)',
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  //Logic for after button is clicked
                  String emailUser = emailController.text.trim();
                  String enteredPW = passwordController.text.trim();
                  String confirmPassword = confirmPasswordController.text.trim();

                  // check for uppercase letter and number
                  bool hasUppercase = enteredPW.contains(RegExp(r'[A-Z]'));
                  bool hasNumber = enteredPW.contains(RegExp(r'[0-9]'));
                  isPasswordValid = hasUppercase && hasNumber;

                  // check if passwords match
                  bool passwordsMatch = (enteredPW == confirmPassword);

                  if (isPasswordValid && passwordsMatch) {
                    // Will handle this later, this is just testing for correctness - will add to db later
                    print('Email: $emailUser');
                    print('Password: $enteredPW');
                  } else {
                    // If conditions are not met, show error snackbar
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          !isPasswordValid
                              ? 'Password must contain at least one uppercase letter and one number'
                              : 'Passwords do not match',
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
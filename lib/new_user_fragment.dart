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
                    hintStyle: TextStyle(color: Colors.white70), // Set hint text color to a lighter shade of white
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
                    hintStyle: TextStyle(color: Colors.white70), // Set hint text color to a lighter shade of white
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
                    hintStyle: TextStyle(color: Colors.white70), // Set hint text color to a lighter shade of white
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Handle submit logic
                  String email = emailController.text.trim();
                  String password = passwordController.text.trim();
                  String confirmPassword = confirmPasswordController.text.trim();

                  // Check if password contains uppercase and number
                  bool hasUppercase = password.contains(RegExp(r'[A-Z]'));
                  bool hasNumber = password.contains(RegExp(r'[0-9]'));
                  isPasswordValid = hasUppercase && hasNumber;

                  // Check if confirm password matches password
                  bool passwordsMatch = password == confirmPassword;

                  if (isPasswordValid && passwordsMatch) {
                    // If all conditions are met, add information to text file
                    // For now, print the information
                    print('Email: $email');
                    print('Password: $password');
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
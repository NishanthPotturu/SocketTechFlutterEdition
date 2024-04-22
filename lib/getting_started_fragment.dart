import 'package:flutter/material.dart';

class GettingStartedFragment extends StatelessWidget {
  const GettingStartedFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Getting Started'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        children: [
          const Text(
            'Thank you for choosing Socket Tech Solutions!\n\n'
            'Before you get started using our devices, please sign in and tap your phone to the Smart Home Firewall\n\n'
            'Then, please review the ID Number that is on your plug\n\n'
            'Next, hit the floating action button in the bottom right to add your device\n\n'
            'If you choose to use the timer feature for the plug, please hit the settings bar and activate the timer\n\n'
            'Please note that if the timer is on, your plug will turn pink and it will not be able to be manually accessed\n\n'
            ,
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
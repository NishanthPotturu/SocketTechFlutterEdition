//Container for the plug objects, when the database sends us the information of a plug, this plug object is populated with information and then
//sent to the plughub fragment to populate the plughub

import 'package:flutter/material.dart';

class PlugContainer extends StatelessWidget {
  final String label;
  final Color color;
  final bool isOn;
  final VoidCallback onToggle;
  final VoidCallback onSettingsPressed;

  const PlugContainer({
    required this.label,
    required this.color,
    required this.isOn,
    required this.onToggle,
    required this.onSettingsPressed,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 196,
      color: color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox(
              width: 80,
              height: 80,
              child: Image.asset('assets/plugImage.png'),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: Text(label),
              ),
              Switch(
                value: isOn,
                onChanged: (value) => onToggle(),
              ),
            ],
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSettingsPressed,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.settings),
                  SizedBox(width: 8),
                  Text('Settings'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
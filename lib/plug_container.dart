import 'package:flutter/material.dart';

class PlugContainer extends StatelessWidget {
  final String label;
  final Color color;

  const PlugContainer({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 160,
      color: color,
      child: Center(
        child: Text(
          label,
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
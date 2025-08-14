import 'package:flutter/material.dart';

class MealItemTrait extends StatelessWidget {
  const MealItemTrait({super.key, required this.icon, required this.trait});
  final IconData icon;
  final String trait;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 15),
        SizedBox(width: 4),
        Text(trait, style: TextStyle(color: Colors.white)),
      ],
    );
  }
}

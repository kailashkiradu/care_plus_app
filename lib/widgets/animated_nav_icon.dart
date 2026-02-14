import 'package:flutter/material.dart';

class AnimatedNavIcon extends StatelessWidget {
  final IconData icon;
  final bool isActive;

  AnimatedNavIcon({required this.icon, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isActive ? 1.15 : 1.0,
      duration: Duration(milliseconds: 200),
      child: Icon(icon),
    );
  }
}

import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Smart Agricultural AI Background Texture
        Positioned.fill(
          child: Image.asset(
            'assets/images/smart_farm_bg.jpg',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            repeat: ImageRepeat.repeat,
          ),
        ),
        // Soft mint translucent overlay for crisp content contrast
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withOpacity(0.40),
                  Colors.white.withOpacity(0.60),
                ],
              ),
            ),
          ),
        ),
        // Main Foreground Content
        child,
      ],
    );
  }
}

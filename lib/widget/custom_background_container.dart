import 'package:flutter/material.dart';

class CustomBackgroundContainer extends StatelessWidget {
  final Widget child;
  final String image;

  const CustomBackgroundContainer({super.key, 
  required this.child, 
  required this.image
  });

  @override
  Widget build(BuildContext context) {
   return Container(
     decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xff060b26), Color(0xff1a1f37)],
        )
     ),
     child: Stack(
      children: [
        Positioned.fill(child: Image.asset(image, fit: BoxFit.cover),
        ),
        SafeArea(
          bottom: false,
          child: child)
      ],
     ),
    );
  }
}
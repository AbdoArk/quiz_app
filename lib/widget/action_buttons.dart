

import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget{
  final Function() onNext;
  final Function() onBack;

  const ActionButtons({super.key, 
  required this.onNext, 
  required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: onBack,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  width: 1,
                  color: const Color(0xFF8D83FF) /* SECONDARY-VIOLET */,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 8,
              children: [
                Icon(Icons.arrow_back_ios),
                Text(
                  'Back',
                  style: TextStyle(
                    color: Colors.white /* MAINE-WHITE */,
                    fontSize: 16,
                    fontFamily: 'Gilroy',
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap:onNext,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: ShapeDecoration(
              color: const Color(0xFF8D83FF) /* SECONDARY-VIOLET */,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 11,
              children: [
                Text(
                  'Next',
                  style: TextStyle(
                    color: Colors.white /* MAINE-WHITE */,
                    fontSize: 16,
                    fontFamily: 'Gilroy',
                  ),
                ),
                Icon(Icons.arrow_forward_ios),
              ],
            ),
          ),
        )

      ],
    );
  }
}


import 'package:flutter/material.dart';
import 'package:quiz_app/views/quiestion_view.dart';
import 'package:quiz_app/widget/custom_background_container.dart';

class StartView extends StatelessWidget {
  const StartView({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: CustomBackgroundContainer(
      image: 'assets/images/GRADINET.png',
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20,),
            Text(
              'Good morning,',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontFamily: 'Gilroy',
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 8,),
            Text(
              'New topic is waiting',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontFamily: 'Gilroy',
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                Navigator.push(context, 
                MaterialPageRoute(
                  builder: (context)=>QuiestionView()));
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 13),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Text(
                      'Start Quiz',
                      style: TextStyle(
                        color: const Color(0xFF2B0062),
                        fontSize: 18,
                        fontFamily: 'Gilroy',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 60,)
          ],
        ),
      ),),
   );
  }
  
}
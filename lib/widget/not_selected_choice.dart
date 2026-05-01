
import 'package:flutter/material.dart';

class NotSelectedChoicesItem extends StatelessWidget{
  final String choice;
  final bool isSelected = false ;
  const NotSelectedChoicesItem({
    super.key, 
    required this.choice, 
  });

  @override
  Widget build(BuildContext context) {
   return Padding(
     padding: const EdgeInsets.only(top: 4, bottom: 4),
     child: Container(
       width: double.infinity,
       padding: const EdgeInsets.all(15),
       decoration: ShapeDecoration(
          color: Colors.white /* MAINE-WHITE */,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
       child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 16,
        children: [
          CircleAvatar(
            radius: 12,
           backgroundColor: Color(0xff2B0063),
           child: Padding(
            padding: const EdgeInsets.all(1.0),
            child: CircleAvatar( 
              backgroundColor:  Colors.white,
            ),),
          ),
          Text(
            choice,
            style: TextStyle(
             color: const Color(0xFF2B0062) /* MAINE-VIOLET */,
             fontSize: 16,
             fontFamily: 'Gilroy',
             fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
     ),
   );
  }
}





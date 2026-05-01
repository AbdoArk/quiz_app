import 'package:flutter/material.dart';

//الافضل عمل اثنين NotChoice , Choice
class SelectedSingleChoicesItem extends StatelessWidget{
  final String choices;
  
  const SelectedSingleChoicesItem({super.key, required this.choices, });

  @override
  Widget build(BuildContext context) {
   return Padding(
     padding: const EdgeInsets.only(top: 4, bottom: 4),
     child: Container(
       width: double.infinity,
       padding: const EdgeInsets.all(15),
       decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.00 , 1.00),
          end:Alignment(1.00 , 0.17) ,
          colors: [const Color(0xffb8b2ff), const Color(0xffc6c2f7)]
          ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12)
        ),),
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
            child:CircleAvatar( 
              backgroundColor:  Color(0xff2B0063),
            ),)),
          Text(
            choices,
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






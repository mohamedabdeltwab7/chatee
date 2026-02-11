import 'package:flutter/material.dart';

import '../constants/colors_manager.dart';

class CustomButton extends StatelessWidget {
   CustomButton({super.key , required this.title , required this.onBtnTap});

  String title;
  void Function() onBtnTap;
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return InkWell(
      onTap: onBtnTap,
      child: Container(
        width: size.width*0.9,
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.all(12),
        decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [
              ColorsManager.lightGreen,
              ColorsManager.darkGreen,
            ],
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
          ),

        ),
        child: Center(
          child: Text(title , style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold
          ),),
        ),
      ),
    );
  }
}

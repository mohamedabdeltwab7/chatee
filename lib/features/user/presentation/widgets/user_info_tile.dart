import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../core/constants/colors_manager.dart';

class UserInfoTile extends StatelessWidget {
   UserInfoTile({super.key , required this.icon , required this.title , required this.subtitle , this.iconColor});

  IconData icon;
  String title;
  String subtitle;
  Color? iconColor;
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Row(
      children: [
        Container(
          width: size.width * 0.12,
          height: size.height * 0.05,
          decoration: BoxDecoration(
            color: ColorsManager.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: iconColor??ColorsManager.green,
          ),
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 14)),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

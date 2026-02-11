import 'package:flutter/cupertino.dart';

import '../../../../core/constants/colors_manager.dart';

class BuildFriendMessage extends StatelessWidget {
  const BuildFriendMessage({super.key, required this.message , required this.dateTime});

  final String message;
  final DateTime dateTime;
  @override
  Widget build(BuildContext context) {
    final String formattedTime = "${dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12}:${dateTime.minute.toString().padLeft(2, '0')} ${dateTime.hour >= 12 ? 'PM' : 'AM'}";
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.all(12),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomLeft: Radius.circular(18),
          ),
          color: ColorsManager.gray,

        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text( message, style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500
            ),),
            const SizedBox(height: 4,),
            Text( formattedTime, style: TextStyle(
                fontSize: 12,
            ),),
          ],
        ),
      ),
    );
  }
}

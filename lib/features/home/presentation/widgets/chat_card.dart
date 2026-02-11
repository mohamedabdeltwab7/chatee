import 'package:flutter/material.dart';

class ChatCard extends StatelessWidget {
   ChatCard({super.key , required this.onChatTap , required this.name , required this.lastMessage });

  void Function() onChatTap;
  String name;
  String lastMessage;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          margin: EdgeInsets.all(12),
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(360),
          ),
          child: Icon(Icons.person  ,size: 40),
        ),
        InkWell(
          onTap:onChatTap ,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name , style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 16
              ),),
              Text(lastMessage , style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 16
              ),),
            ],
          ),
        )
      ],
    );
  }
}

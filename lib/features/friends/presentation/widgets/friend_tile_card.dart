import 'package:flutter/material.dart';

import '../../../../core/constants/colors_manager.dart';
import '../../data/models/user_preview_model.dart';

class FriendTileCard extends StatelessWidget {
  FriendTileCard({
    super.key,
    required this.name,
    required this.username,
    required this.onTap,
    required this.status,
  });

  final String name;
  final String username;
  final Function() onTap;
  final FriendStatus status;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.all(12),
      padding: EdgeInsets.all(12),
      width: size.width * 0.9,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: Offset(0, 6),
            blurRadius: 18,
          ),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
           child: Icon(Icons.person , color: ColorsManager.purple , size: 32,),
          ),
          SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "@${username}",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Spacer(),
          GestureDetector(
            onTap: onTap,
            child: status == FriendStatus.requested
                ? Text(
                    "Requested",
                    style: TextStyle(color: ColorsManager.purple),
                  )
                : Column(
                    children: [
                      Icon(Icons.person_add, color: ColorsManager.purple),
                      Text(
                        "Add Friend",
                        style: TextStyle(
                          color: ColorsManager.purple,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

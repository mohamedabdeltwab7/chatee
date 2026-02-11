import 'package:flutter/material.dart';

class FriendAvatar extends StatelessWidget {
  const FriendAvatar({super.key, required this.username});

  final String username;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: const CircleAvatar(
                radius: 32,
                child: Icon(Icons.person),
              ),
            ),
            Positioned(
              top: 60,
              right: 12,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.green, width: 2),
                ),
              ),
            ),
          ],
        ),
        Text(
          username,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

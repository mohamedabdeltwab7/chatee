import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/core/constants/colors_manager.dart';
import 'package:heyo/features/chat/presentation/manager/chat_cubit.dart';
import 'package:heyo/features/chat/presentation/widgets/build_friend_message.dart';
import 'package:heyo/features/friends/data/models/friend_model.dart';
import 'package:heyo/features/chat/presentation/widgets/build_my_message.dart';
import 'package:heyo/core/widgets/custom_text_form_field.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var args = ModalRoute.of(context)!.settings.arguments as FriendModel;
    return BlocProvider(
  create: (context) => ChatCubit()..getMessages(receiverId: args.uid),
  child: Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        titleSpacing: -10,
        iconTheme: IconThemeData(size: 30, color: Colors.black),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.all(12),
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(360),
              ),
              child: Icon(Icons.person, size: 30),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  args.fullName,
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                ),
                Text(
                  args.username,
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      body: BlocBuilder<ChatCubit, ChatState>(
  builder: (context, state) {
    var cubit = ChatCubit.get(context);
    return Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: cubit.messages.length,
              itemBuilder: (context, index) {
                var message = cubit.messages[index];
                if (FirebaseAuth.instance.currentUser!.uid == message.senderId) {
                  return BuildMyMessage(message:message.text , dateTime: message.dateTime,);
                } else {
                  return   BuildFriendMessage(message:message.text , dateTime: message.dateTime,);
                }
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: CustomTextFormField(
              onSubmit: (message) {
                if (message.trim().isEmpty) return;
                cubit.sendMessage(args.uid, cubit.chatController.text);
                cubit.chatController.clear();
              },
              hintText: "Message",
              prefixIcon: Icons.message,
              suffixIcon: Icons.send_rounded,
              controller: cubit.chatController,
              onSuffixTap: () {
                final message = cubit.chatController.text.trim();
                if(message.isEmpty) return;
                cubit.sendMessage(args.uid, message);
                cubit.chatController.clear();
              },
            ),
          ),
        ],
      );
  },
),
    ),
);
  }
}

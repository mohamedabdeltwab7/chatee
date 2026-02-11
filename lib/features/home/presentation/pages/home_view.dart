import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/features/chat/presentation/manager/chat_cubit.dart';
import 'package:heyo/features/friends/data/models/friend_model.dart';
import 'package:heyo/features/friends/presentation/manager/friend_cubit.dart';

import '../../../../core/constants/routes_name.dart';
import '../widgets/chat_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendCubit, FriendState>(
      builder: (context, state) {
        var chatCubit = ChatCubit.get(context);

        final friends = state.friends;
        for (var f in friends) {
          ChatCubit.get(context).getLastMessage(friendId: f.uid);
        }
        final List<FriendModel> sortedFriends = chatCubit.getSortedFriends(
          friends,
        );

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: sortedFriends.length,
                itemBuilder: (context, index) {
                  var friend = sortedFriends[index];
                  ChatCubit.get(context).getLastMessage(friendId: friend.uid);
                  return BlocBuilder<ChatCubit, ChatState>(
                    builder: (context, state) {
                      var lastMsgModel = chatCubit.lastMessages[friend.uid];
                      String lastMessageText = lastMsgModel?.text ?? "";
                      return ChatCard(
                        name: sortedFriends[index].fullName,
                        lastMessage: lastMessageText,
                        onChatTap: () => Navigator.pushNamed(
                          context,
                          RoutesName.chat,
                          arguments: friend,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

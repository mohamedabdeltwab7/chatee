import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/features/chat/data/models/message_model.dart';
import 'package:meta/meta.dart';

import '../../../friends/data/models/friend_model.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  TextEditingController chatController = TextEditingController();
  static ChatCubit get(context) => BlocProvider.of(context);

  //generate chat id
  String getChatId(String uId1, String uId2) {
    return uId1.hashCode <= uId2.hashCode ? '${uId1}_$uId2' : '${uId2}_$uId1';
  }

  Future<void> sendMessage(String receiverId, String text) async {
    final myId = FirebaseAuth.instance.currentUser!.uid;
    String chatId = getChatId(myId, receiverId);
    MessageModel model = MessageModel(
      text: text,
      senderId: myId,
      receiverId: receiverId,
      dateTime: DateTime.now(),
    );
    try {
      FirebaseFirestore.instance
          .collection("chats")
          .doc(chatId)
          .collection("messages")
          .add(model.toMap());
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  List<MessageModel> messages = [];
  void getMessages({required String receiverId}) {
    final myId = FirebaseAuth.instance.currentUser!.uid;
    String chatId = getChatId(myId, receiverId);

    FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('dateTime', descending: true)
        .snapshots()
        .listen((event) {
          messages = [];
          for (var doc in event.docs) {
            messages.add(MessageModel.formMap(doc.data()));
          }
          emit(GetMessagesSuccessState());
        });
  }

  Map<String, MessageModel> lastMessages = {};
  void getLastMessage({required String friendId}) {
    final myId = FirebaseAuth.instance.currentUser!.uid;
    String chatId = getChatId(myId, friendId);

    FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('dateTime', descending: true)
        .limit(1)
        .snapshots()
        .listen((event) {
          if (event.docs.isNotEmpty) {
            lastMessages[friendId] = MessageModel.formMap(
              event.docs.first.data(),
            );
            emit(GetLastMessageSuccessState());
          }
        });
  }

  // sort friends by last message
  List<FriendModel> getSortedFriends(List<FriendModel> originalFriends) {
    List<FriendModel> sorted = List.from(originalFriends);

    sorted.sort((a, b) {
      var lastMsgA = lastMessages[a.uid]?.dateTime;
      var lastMsgB = lastMessages[b.uid]?.dateTime;

      if (lastMsgA == null && lastMsgB == null) return 0;
      if (lastMsgA == null) return 1;
      if (lastMsgB == null) return -1;

      return lastMsgB.compareTo(lastMsgA);
    });

    return sorted;
  }
}

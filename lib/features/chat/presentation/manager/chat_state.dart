part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class GetMessagesSuccessState extends ChatState{

}
final class GetLastMessageSuccessState extends ChatState{

}




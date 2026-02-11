part of 'friend_cubit.dart';

class FriendState {
  final List<UserPreviewModel> users;
  final List<FriendModel> friends;
  final List<FriendRequestModel> requests;

  final bool loadingUsers;
  final bool loadingFriends;
  final bool loadingRequests;

  final String? error;

  FriendState({
    this.users = const [],
    this.friends = const [],
    this.requests = const [],
    this.loadingUsers = false,
    this.loadingFriends = false,
    this.loadingRequests = false,
    this.error,
  });

  FriendState copyWith({
    List<UserPreviewModel>? users,
    List<FriendModel>? friends,
    List<FriendRequestModel>? requests,
    bool? loadingUsers,
    bool? loadingFriends,
    bool? loadingRequests,
    String? error,
  }) {
    return FriendState(
      users: users ?? this.users,
      friends: friends ?? this.friends,
      requests: requests ?? this.requests,
      loadingUsers: loadingUsers ?? this.loadingUsers,
      loadingFriends: loadingFriends ?? this.loadingFriends,
      loadingRequests: loadingRequests ?? this.loadingRequests,
      error: error,
    );
  }
}

final class FriendInitial extends FriendState {}

// final class GetUsersSuccessState extends FriendState {
//   List<UserPreviewModel> users;
//   GetUsersSuccessState(this.users);
// }
//
// final class GetUsersLoadingState extends FriendState {}
//
// final class GetUsersErrorState extends FriendState {
//   String message;
//   GetUsersErrorState(this.message);
// }
//
// // requests
// class GetFriendRequestsLoadingState extends FriendState {}
//
// class GetFriendRequestsSuccessState extends FriendState {
//   final List<FriendRequestModel> requests;
//   GetFriendRequestsSuccessState(this.requests);
// }
//
// class GetFriendRequestsErrorState extends FriendState {
//   final String message;
//   GetFriendRequestsErrorState(this.message);
// }
//
// /// get friends
// class GetFriendsLoadingState extends FriendState {}
//
// class GetFriendsSuccessState extends FriendState {
//   final List<FriendModel> friends;
//   GetFriendsSuccessState(this.friends);
// }
//
// class GetFriendsErrorState extends FriendState {
//   final String message;
//   GetFriendsErrorState(this.message);
// }


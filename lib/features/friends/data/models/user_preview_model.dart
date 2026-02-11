class UserPreviewModel {
  final String? uid;
  final String? fullName;
  final String? username;
  final bool? isOnline;
  final FriendStatus status;

  UserPreviewModel({
    required this.uid,
    required this.username,
    required this.fullName,
    required this.isOnline,
    this.status = FriendStatus.none,
  });

  UserPreviewModel copyWith({FriendStatus? status}) {
    return UserPreviewModel(
      uid: uid,
      username: username,
      fullName: fullName,
      isOnline: isOnline,
      status: status ?? this.status,
    );
  }

  factory UserPreviewModel.fromMap(Map<String, dynamic> map) {
    return UserPreviewModel(
      uid: map["uid"],
      username: map["username"],
      fullName: map["fullName"],
      isOnline: map["isOnline"],
      status: FriendStatus.none,
    );
  }
}

enum FriendStatus { none, requested, accepted }

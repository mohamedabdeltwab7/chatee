class FriendModel {
  final String uid;
  final String username;
  final String fullName;
  final bool isOnline;

  FriendModel({
    required this.uid,
    required this.username,
    required this.fullName,
    required this.isOnline,
  });

  factory FriendModel.fromMap(Map<String, dynamic> map) {
    return FriendModel(
      uid: map['uid'] ?? '',
      username: map['username'] ?? '',
      fullName: map['fullName'] ?? '',
      isOnline: map['isOnline'] ?? false,
    );
  }
}

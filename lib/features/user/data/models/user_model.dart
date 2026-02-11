class UserModel {
  final String uid;
  final String username;
  final String fullName;
  final String? email;
  final String photoUrl;
  final bool isOnline;
  final bool profileCompleted;
  final DateTime createdAt;
  final DateTime lastSeen;

  UserModel({
    required this.uid,
    required this.username,
    required this.fullName,
    this.email,
    required this.photoUrl,
    required this.isOnline,
    required this.profileCompleted,
    required this.createdAt,
    required this.lastSeen,
  });

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "username": username,
      "fullName": fullName,
      "email": email,
      "photoUrl": photoUrl,
      "isOnline": isOnline,
      "profileCompleted": profileCompleted,
      "createdAt": createdAt,
      "lastSeen": lastSeen,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map["uid"],
      username: map["username"],
      fullName: map["fullName"],
      email: map["email"],
      photoUrl: map["photoUrl"] ?? '',
      isOnline: map["isOnline"] ?? false,
      profileCompleted: map["profileCompleted"] ?? false,
      createdAt: (map["createdAt"]).toDate(),
      lastSeen: (map["lastSeen"]).toDate(),
    );
  }
}

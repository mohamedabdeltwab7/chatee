import 'package:cloud_firestore/cloud_firestore.dart';

class FriendRequestModel {
  final String fromUid;
  final String fromUsername;
  final String fromFullName;
  final DateTime createdAt;
  final String status;

  FriendRequestModel({
    required this.fromUid,
    required this.fromUsername,
    required this.fromFullName,
    required this.createdAt,
    required this.status,
  });

  factory FriendRequestModel.fromMap(Map<String, dynamic> map) {
    return FriendRequestModel(
      fromUid: map['fromUid'],
      fromUsername: map['fromUsername'],
      fromFullName: map['fromFullName'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      status: map['status'],
    );
  }

   Map<String, dynamic> toMap() {
    return {
      'fromUid': fromUid,
      'fromUsername': fromUsername,
      'fromFullName': fromFullName,
      'createdAt': Timestamp.fromDate(createdAt),
      'status': status,
    };
  }
}

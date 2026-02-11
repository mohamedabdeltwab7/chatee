import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/features/friends/data/models/user_preview_model.dart';
import '../../data/models/friend_model.dart';
import '../../data/models/friend_request_model.dart';
part 'friend_state.dart';

class FriendCubit extends Cubit<FriendState> {
  FriendCubit() : super(FriendState());

  static FriendCubit get(context) => BlocProvider.of(context);

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final myUid = FirebaseAuth.instance.currentUser!.uid;

  /// ================= USERS =================
  Future<void> getAllUsers() async {
    emit(state.copyWith(loadingUsers: true));

    try {
      final usersSnapshot = await firestore.collection("users").get();

      // get friends
      final friendsSnapshot = await firestore
          .collection("users")
          .doc(myUid)
          .collection("friends")
          .get();
      final friendIds = friendsSnapshot.docs.map((e) => e.id).toSet();

      // get sent requests
      final sentRequestsSnapshot = await firestore
          .collection("users")
          .doc(myUid)
          .collection("sentRequests")
          .get();
      final sentIds = sentRequestsSnapshot.docs.map((e) => e.id).toSet();

      // get incoming requests
      final incomingRequestsSnapshot = await firestore
          .collection("users")
          .doc(myUid)
          .collection("friendRequests")
          .get();
      final incomingIds = incomingRequestsSnapshot.docs.map((e) => e.id).toSet();

      // get all users except me and friends
      final List<UserPreviewModel> allUsers = usersSnapshot.docs
          .where((doc) => doc.id != myUid)
          .map((doc) {
        final data = doc.data();
        data['uid'] = doc.id;

        var user = UserPreviewModel.fromMap(data);

        if (friendIds.contains(doc.id)) {
          return user.copyWith(status: FriendStatus.accepted);
        }
        else if (sentIds.contains(doc.id) || incomingIds.contains(doc.id)) {
          return user.copyWith(status: FriendStatus.requested);
        }
        else {
          return user.copyWith(status: FriendStatus.none);
        }
      }).toList();


      emit(state.copyWith(
        users: allUsers,
        loadingUsers: false,
      ));
    } catch (e) {
      print(e.toString());
      emit(state.copyWith(
        loadingUsers: false,
        error: e.toString(),
      ));
    }
  }

  /// ================= FRIEND REQUEST =================
  Future<void> addFriendRequest({
    required UserPreviewModel friend,
    required String myUsername,
    required String myFullName,
  }) async {
    final request = FriendRequestModel(
      fromUid: myUid,
      fromUsername: myUsername,
      fromFullName: myFullName,
      createdAt: DateTime.now(),
      status: "pending",
    );

    markUserRequested(friend.uid!);

    try {
      await firestore
          .collection("users")
          .doc(friend.uid!)
          .collection("friendRequests")
          .doc(myUid)
          .set(request.toMap());

      await firestore
          .collection("users")
          .doc(myUid)
          .collection("sentRequests")
          .doc(friend.uid)
          .set({'uid': friend.uid});

    } catch (e) {
      getAllUsers();
    }
  }

  void markUserRequested(String friendUid) {
    final updatedUsers = state.users.map((user) {
      if (user.uid == friendUid) {
        return user.copyWith(status: FriendStatus.requested);
      }
      return user;
    }).toList();
    emit(state.copyWith(users: updatedUsers));
  }


  /// ================= REQUESTS (Incoming) =================
  Future<void> getFriendRequests() async {
    emit(state.copyWith(loadingRequests: true));
    try {
      final snapshot = await firestore
          .collection("users")
          .doc(myUid)
          .collection("friendRequests")
          .get();

      final requests = snapshot.docs
          .map((doc) => FriendRequestModel.fromMap(doc.data()))
          .toList();

      emit(state.copyWith(requests: requests, loadingRequests: false));
    } catch (e) {
      emit(state.copyWith(loadingRequests: false, error: e.toString()));
    }
  }

  /// ================= FRIENDS (Accepted) =================
  Future<void> getFriends() async {
    emit(state.copyWith(loadingFriends: true));
    try {
      final snapshot = await firestore
          .collection("users")
          .doc(myUid)
          .collection("friends")
          .get();

      final friends = snapshot.docs
          .map((doc) => FriendModel.fromMap(doc.data()))
          .toList();

      emit(state.copyWith(friends: friends, loadingFriends: false));
    } catch (e) {
      emit(state.copyWith(loadingFriends: false, error: e.toString()));
    }
  }

  /// ================= ACCEPT REQUEST =================
  Future<void> acceptFriendRequest({
    required FriendRequestModel req,
    required String myUsername,
    required String myFullName,
  }) async {
    final myRef = firestore.collection("users").doc(myUid);
    final friendRef = firestore.collection("users").doc(req.fromUid);

    await myRef.collection("friends").doc(req.fromUid).set({
      "uid": req.fromUid,
      "username": req.fromUsername,
      "fullName": req.fromFullName,
    });

    await friendRef.collection("friends").doc(myUid).set({
      "uid": myUid,
      "username": myUsername,
      "fullName": myFullName,
    });

    await myRef.collection("friendRequests").doc(req.fromUid).delete();
    await friendRef.collection("sentRequests").doc(myUid).delete();

    getFriends();
    getFriendRequests();
    getAllUsers();
  }
}
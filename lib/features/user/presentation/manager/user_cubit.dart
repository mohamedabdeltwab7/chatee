import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import '../../data/models/user_model.dart';
part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  /// key and controllers
  TextEditingController usernameController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  ///
  CollectionReference users = FirebaseFirestore.instance.collection('users');

  ///cubit getter
  static UserCubit get(context) => BlocProvider.of(context);

  final uid = FirebaseAuth.instance.currentUser!.uid;
  final email = FirebaseAuth.instance.currentUser!.email;


  /// add user to firestore
  Future<void> addUser(UserModel user) async {
    emit(AddUserLoadingState());
    await users.doc(user.uid).set(user.toMap() ,SetOptions(merge: true),);
    emit(AddUserSuccessState("User added successfully"));
  }

  /// get current user from firestore
  Future<void> getCurrentUser() async {
    emit(GetUserLoadingState());

    try {
      final doc = await users.doc(uid).get();

      if (!doc.exists) {
        emit(GetUserErrorState("User not found"));
        return;
      }

      final user = UserModel.fromMap(doc.data() as Map<String, dynamic>);

      emit(GetUserSuccessState(user));
    } catch (e) {
      emit(GetUserErrorState(e.toString()));
    }
  }


}

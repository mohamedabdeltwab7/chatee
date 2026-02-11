import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  // controllers and form key
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // get instance
  static AuthCubit get(context) => BlocProvider.of(context);

  // login
  Future<void> login() async {
    emit(LoginLoadingState());
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passController.text,
      );
      emit(LoginSuccessState("successful login , welcome dear"));
    } on FirebaseAuthException catch (e) {
      emit(LoginErrorState("invalid email or password"));
      print(e);

      if (e.code == 'user-not-found') {
        emit(LoginErrorState("invalid email or password"));
      } else if (e.code == 'wrong-password') {
        emit(LoginErrorState("invalid email or password"));
      }
    }
  }

  // register
  Future<void> signup() async {
    emit(SignupLoadingState());
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passController.text,
          );
      emit(SignupSuccessState(""));
    } on FirebaseAuthException catch (e) {
      emit(
        SignupErrorState(
          e.code == "weak-password" ? "weak-password" : "email-already-in-use",
        ),
      );
      print(e);
      if (e.code == 'weak-password') {
        emit(SignupErrorState("weak-password"));
      } else if (e.code == 'email-already-in-use') {
        emit(SignupErrorState('The account already exists for that email.'));
      }
    } catch (e) {
      print(e);
    }
  }
}

import 'package:animate_do/animate_do.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:heyo/core/constants/routes_name.dart';
import '../../core/servecies/shared_prefs_helper.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Swing(
              child: Image.asset("assets/images/logo.png"),
              onFinish: (direction) {
                bool isFirstTime = SharedPrefsHelper.getFirstTimeState();
                Future.delayed(Duration(seconds: 1), () {
                  if (isFirstTime) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      RoutesName.onboarding,
                      (route) => false,
                    );
                  }
                  if (FirebaseAuth.instance.currentUser == null) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      RoutesName.signin,
                      (route) => false,
                    );
                  } else {
                    final uid = FirebaseAuth.instance.currentUser!.uid;

                    FirebaseFirestore.instance
                        .collection('users')
                        .doc(uid)
                        .get()
                        .then((doc) {
                          final isProfileCompleted =
                              doc.data()?['profileCompleted'] ?? false;

                          if (isProfileCompleted) {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              RoutesName.home,
                              (route) => false,
                            );
                          } else {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              RoutesName.userInfo,
                              (route) => false,
                            );
                          }
                        });
                  }
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:heyo/core/constants/routes_name.dart';
import 'package:heyo/core/servecies/shared_prefs_helper.dart';
import 'package:heyo/core/widgets/custom_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset("assets/images/Illustration.png"),
          Text(
            "Break the\nboundaries and\nconnect with\npeople all over the\nworld",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 28,
            ),
          ),

          Center(
            child: CustomButton(
              title: "Get Started",
              onBtnTap: () async {
                await SharedPrefsHelper.setFirstTime(false);
                Navigator.pushReplacementNamed(context, RoutesName.signin);
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/core/constants/colors_manager.dart';
import 'package:heyo/core/constants/routes_name.dart';
import 'package:heyo/core/widgets/custom_button.dart';
import 'package:heyo/core/widgets/custom_text_form_field.dart';
import 'package:heyo/features/auth/presentation/manager/auth_cubit.dart';
import '../widgets/auth_states_helper.dart';


class SigninView extends StatelessWidget {
  SigninView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is LoginSuccessState) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  RoutesName.userInfo,
                  (route) => false,
                );
                AuthStatesHelper.customToast(
                  color: ColorsManager.darkGreen,
                  context: context,
                  message: state.message,
                );
              } else if (state is LoginErrorState) {
                Navigator.pop(context);
                AuthStatesHelper.customToast(
                  color: Colors.red,
                  context: context,
                  message: state.errorMessage,
                );
              } else if (state is LoginLoadingState) {
                AuthStatesHelper.loading(context);
              }
            },
            builder: (context, state) {
              var cubit = AuthCubit.get(context);
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/logo.png"),
                  SizedBox(height: size.height * 0.15),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Hey there!\nLog in and let’s get started 🚀",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      " Email",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: CustomTextFormField(
                      hintText: "Email",
                      prefixIcon: Icons.email,
                      controller: cubit.emailController,
                    ),
                  ),
                  SizedBox(height: 25),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      " Password",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: CustomTextFormField(
                      hintText: "Password",
                      prefixIcon: Icons.lock,
                      obSecureText: true,
                      controller: cubit.passController,
                    ),
                  ),
                  SizedBox(height: 5),
                  SizedBox(height: 30),
                  CustomButton(
                    title: "Continue",
                    onBtnTap: () {
                      cubit.login();
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Do not have account ? ",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      InkWell(
                        onTap: () =>
                            Navigator.of(context).pushNamed(RoutesName.signup),
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            color: ColorsManager.darkGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            decoration: TextDecoration.underline,
                            decorationColor: ColorsManager.darkGreen,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

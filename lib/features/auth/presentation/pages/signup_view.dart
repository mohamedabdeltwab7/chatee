import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/colors_manager.dart';
import '../../../../core/constants/routes_name.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/validators.dart';
import '../manager/auth_cubit.dart';
import '../widgets/auth_states_helper.dart';

class SignupView extends StatelessWidget {
  SignupView({super.key});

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
              if (state is SignupSuccessState) {
                Navigator.pushNamedAndRemoveUntil(context, RoutesName.userInfo , (route) => false,);
                AuthStatesHelper.customToast(
                  color: ColorsManager.darkGreen,
                  context: context,
                  message: state.message,
                );
              } else if (state is SignupErrorState) {
                Navigator.pop(context);
                AuthStatesHelper.customToast(
                  color: Colors.red,
                  context: context,
                  message: state.errorMessage,
                );
              } else if (state is SignupLoadingState) {
                AuthStatesHelper.loading(context);
              }
            },
            builder: (context, state) {
              var cubit = AuthCubit.get(context);
              return Form(
                key: cubit.formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/logo.png"),
                    SizedBox(height: size.height * 0.10),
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
                    SizedBox(height: 15),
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
                    // SizedBox(height: 10),
                    // CustomTextFormField(
                    //   hintText: "Name",
                    //   prefixIcon: Icons.person,
                    //   controller: cubit.nameController,
                    //   validator: AppValidators.validateFullName,
                    // ),
                    // SizedBox(height: 25),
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
                    CustomTextFormField(
                      hintText: "Email",
                      prefixIcon: Icons.email,
                      controller: cubit.emailController,
                      validator: AppValidators.validateEmail,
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
                    CustomTextFormField(
                      hintText: "Password",
                      prefixIcon: Icons.lock,
                      obSecureText: true,
                      controller: cubit.passController,
                    ),
                    SizedBox(height: 5),
                    SizedBox(height: 30),
                    CustomButton(
                      title: "Continue",
                      onBtnTap: () {
                        if(cubit.formKey.currentState!.validate()){
                          cubit.signup();
                        }

                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have account ? ",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.of(
                            context,
                          ).pop(),
                          child: Text(
                            "Sign In",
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
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/core/widgets/custom_button.dart';
import 'package:heyo/core/widgets/custom_text_form_field.dart';
import 'package:heyo/core/widgets/validators.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/colors_manager.dart';
import '../../../../core/constants/routes_name.dart';
import '../../../../core/servecies/shared_prefs_helper.dart';
import '../../../auth/presentation/widgets/auth_states_helper.dart';
import '../../data/models/user_model.dart';
import '../manager/user_cubit.dart';

class ProfileSetupView extends StatefulWidget {
  ProfileSetupView({super.key});

  @override
  State<ProfileSetupView> createState() => _ProfileSetupViewState();
}

class _ProfileSetupViewState extends State<ProfileSetupView> {
  File? _selectedImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserCubit(),
      child: Scaffold(
        body: BlocConsumer<UserCubit, UserState>(
          listener: (context, state) {
            if (state is AddUserSuccessState) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                RoutesName.home,
                (route) => false,
              );
              AuthStatesHelper.customToast(
                color: ColorsManager.darkGreen,
                context: context,
                message: state.message,
              );
              // } else if (state is AddUserErrorState) {
              //   Navigator.pop(context);
              //   AuthStatesHelper.customToast(
              //     color: Colors.red,
              //     context: context,
              //     message: state.message,
              //   );
            } else if (state is AddUserLoadingState) {
              AuthStatesHelper.loading(context);
            }
          },
          builder: (context, state) {
            var cubit = UserCubit.get(context);
            return Form(
              key: cubit.formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage: _selectedImage != null
                          ? FileImage(_selectedImage!)
                          : const AssetImage("assets/images/profile_pic.png")
                                as ImageProvider,
                    ),

                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "pick your image",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Enter your full name",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CustomTextFormField(
                      hintText: "full name",
                      prefixIcon: Icons.person,
                      validator: AppValidators.validateFullName,
                      controller: cubit.fullNameController,
                    ),
                  ),
                  SizedBox(height: 8,),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "What should people call you ?",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CustomTextFormField(
                      hintText: "Username",
                      prefixIcon: Icons.person,
                      validator: AppValidators.validateUsername,
                      controller: cubit.usernameController,
                    ),
                  ),
                  SizedBox(height: 25),

                  CustomButton(
                    title: "Continue",
                    onBtnTap: () {
                      SharedPrefsHelper.setProfileCompleted(true);
                      if (cubit.formKey.currentState!.validate()) {
                        cubit.addUser(
                          UserModel(
                            username: cubit.usernameController.text,
                            createdAt: DateTime.now(),
                            photoUrl: "",
                            fullName: cubit.fullNameController.text,
                            isOnline: false,
                            profileCompleted: true,
                            lastSeen: DateTime.now(),
                            uid: cubit.uid,
                            email: cubit.email,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

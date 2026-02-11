import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/core/constants/colors_manager.dart';
import 'package:heyo/core/constants/routes_name.dart';
import 'package:heyo/features/user/data/models/user_model.dart';
import '../manager/user_cubit.dart';
import '../widgets/user_info_tile.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          UserModel? user;
          bool isLoading = false;
          if (state is GetUserSuccessState) {
            user = state.user;
          } else if (state is GetUserLoadingState) {
            isLoading = true;
          }
          var cubit = UserCubit.get(context);
          return isLoading
              ? Center(child: CircularProgressIndicator())
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 65,
                      child: Icon(Icons.person , color: ColorsManager.purple, size: 55,),
                    ),
                    SizedBox(height: 10),
                    Text(
                      user?.fullName ?? "",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      cubit.email ?? "",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: ColorsManager.green,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Online",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: ColorsManager.green,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      margin: EdgeInsets.all(12),
                      padding: EdgeInsets.all(12),
                      width: size.width * 0.9,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.6),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            offset: Offset(0, 6),
                            blurRadius: 18,
                          ),
                        ],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Profile Details",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: UserInfoTile(
                              icon: CupertinoIcons.person_alt,
                              title: "Username",
                              subtitle: user?.username ?? "",
                              iconColor: ColorsManager.purple,
                            ),
                          ),
                          Divider(color: Colors.black.withOpacity(0.3)),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: UserInfoTile(
                              icon: Icons.email,
                              title: "Email",
                              subtitle: user?.email ?? "",
                            ),
                          ),
                          Divider(color: Colors.black.withOpacity(0.3)),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: UserInfoTile(
                              icon: Icons.date_range,
                              title: "Joined",
                              subtitle: user!.createdAt.toString().substring(
                                0,
                                10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // InkWell(
                    //   onTap: () {
                    //     Navigator.pushNamed(context, RoutesName.requests);
                    //   },
                    //   child: Container(
                    //     margin: EdgeInsets.all(12),
                    //     padding: EdgeInsets.all(12),
                    //     width: size.width * 0.9,
                    //     height: size.height * 0.06,
                    //     decoration: BoxDecoration(
                    //       color: Colors.green,
                    //       borderRadius: BorderRadius.circular(12),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         Icon(Icons.person_add, color: Colors.white),
                    //         Text(
                    //           "Friends Requests",
                    //           style: TextStyle(
                    //             fontSize: 18,
                    //             fontWeight: FontWeight.w500,
                    //             color: Colors.white,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    SizedBox(height: 12),
                    GestureDetector(
                      onTap: () async {
                        await FirebaseAuth.instance.signOut();
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          RoutesName.signin,
                          (route) => false,
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.all(12),
                        padding: EdgeInsets.all(12),
                        width: size.width * 0.9,
                        height: size.height * 0.06,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.logout, color: Colors.white),
                            Text(
                              "Logout",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/features/friends/presentation/manager/friend_cubit.dart';

import '../../../../core/constants/colors_manager.dart';
import '../../../auth/presentation/widgets/auth_states_helper.dart';
import '../../../user/presentation/manager/user_cubit.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // return BlocBuilder<FriendCubit, FriendState>(
    //   builder: (context, state) {
    //     final cubit = FriendCubit.get(context);
    //     final requests = state.requests;
    //     return Scaffold(
    //       body: Column(
    //         children: [
    //           Align(
    //             alignment: Alignment.centerLeft,
    //             child: Padding(
    //               padding: const EdgeInsets.all(12.0),
    //               child: Row(
    //                 children: [
    //                   Text(
    //                     "Friends Requests",
    //                     style: TextStyle(
    //                       fontSize: 18,
    //                       fontWeight: FontWeight.w500,
    //                       color: ColorsManager.purple,
    //                     ),
    //                   ),
    //                   Spacer(),
    //                   Text(
    //                     "See All",
    //                     style: TextStyle(
    //                       fontSize: 18,
    //                       fontWeight: FontWeight.w700,
    //                       color: ColorsManager.purple,
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ),
    //           ),
    //           Expanded(
    //             child: ListView.builder(
    //               itemCount: requests.length,
    //               itemBuilder: (context, index) {
    //               return Container(
    //                 margin: EdgeInsets.all(8),
    //                 padding: EdgeInsets.all(12),
    //                 width: size.width * 0.95,
    //                 decoration: BoxDecoration(
    //                   color: Colors.white.withOpacity(0.6),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Colors.black.withOpacity(0.1),
    //                       offset: Offset(0, 6),
    //                       blurRadius: 18,
    //                     ),
    //                   ],
    //                   borderRadius: BorderRadius.circular(12),
    //                 ),
    //                 child: Row(
    //                   children: [
    //                     CircleAvatar(
    //                       radius: 32,
    //                       child: Icon(
    //                         Icons.person,
    //                         color: ColorsManager.purple,
    //                         size: 32,
    //                       ),
    //                     ),
    //                     SizedBox(width: 8),
    //                     Expanded(
    //                       child: Column(
    //                         mainAxisSize: MainAxisSize.min,
    //                         crossAxisAlignment: CrossAxisAlignment.start,
    //                         children: [
    //                           Text(
    //                             requests[index].fromUsername,
    //                             maxLines: 1,
    //                             overflow: TextOverflow.ellipsis,
    //                             style: TextStyle(
    //                               color: Colors.black,
    //                               fontSize: 18,
    //                               fontWeight: FontWeight.w500,
    //                             ),
    //                           ),
    //                           Text(
    //                             "@${requests[index].fromUsername}",
    //                             maxLines: 1,
    //                             overflow: TextOverflow.ellipsis,
    //                             style: TextStyle(
    //                               color: Colors.black,
    //                               fontSize: 14,
    //                               fontWeight: FontWeight.w400,
    //                             ),
    //                           ),
    //                         ],
    //                       ),
    //                     ),
    //                     InkWell(
    //                       onTap: () {
    //                         cubit.acceptFriendRequest(req: req, myUsername: , myFullName: myFullName)
    //                       },
    //                       child: Container(
    //                         padding: EdgeInsets.all(6),
    //                         margin: EdgeInsets.all(4),
    //                         decoration: BoxDecoration(
    //                           color: ColorsManager.purple,
    //                           borderRadius: BorderRadius.circular(8),
    //                         ),
    //                         child: Text(
    //                           "Accept",
    //                           style: TextStyle(color: Colors.white, fontSize: 18),
    //                         ),
    //                       ),
    //                     ),
    //                     Container(
    //                       padding: EdgeInsets.all(6),
    //                       margin: EdgeInsets.all(4),
    //                       decoration: BoxDecoration(
    //                         color: ColorsManager.gray,
    //                         borderRadius: BorderRadius.circular(8),
    //                       ),
    //                       child: Text(
    //                         "Decline",
    //                         style: TextStyle(
    //                             color: ColorsManager.purple, fontSize: 18),
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //               );
    //             },),
    //           ),
    //
    //           ///////////////////////////////////////////////////////////////
    //           // Align(
    //           //   alignment: Alignment.centerLeft,
    //           //   child: Padding(
    //           //     padding: const EdgeInsets.all(8.0),
    //           //     child: Text(
    //           //       "Activity",
    //           //       style: TextStyle(
    //           //         fontSize: 18,
    //           //         fontWeight: FontWeight.w500,
    //           //         color: ColorsManager.purple,
    //           //       ),
    //           //     ),
    //           //   ),
    //           // ),
    //           // Container(
    //           //   margin: EdgeInsets.all(8),
    //           //   padding: EdgeInsets.all(12),
    //           //   width: size.width * 0.95,
    //           //   decoration: BoxDecoration(
    //           //     color: Colors.white.withOpacity(0.6),
    //           //     boxShadow: [
    //           //       BoxShadow(
    //           //         color: Colors.black.withOpacity(0.1),
    //           //         offset: Offset(0, 6),
    //           //         blurRadius: 18,
    //           //       ),
    //           //     ],
    //           //     borderRadius: BorderRadius.circular(12),
    //           //   ),
    //           //   child: Row(
    //           //     children: [
    //           //       CircleAvatar(
    //           //         radius: 32,
    //           //         child: Icon(
    //           //           Icons.person,
    //           //           color: ColorsManager.purple,
    //           //           size: 32,
    //           //         ),
    //           //       ),
    //           //       SizedBox(width: 8),
    //           //       Expanded(
    //           //         child: Column(
    //           //           mainAxisSize: MainAxisSize.min,
    //           //           crossAxisAlignment: CrossAxisAlignment.start,
    //           //           children: [
    //           //             Text(
    //           //               "mohamed abdeltwab accepted your friend request",
    //           //               maxLines: 2,
    //           //               overflow: TextOverflow.ellipsis,
    //           //               style: TextStyle(
    //           //                 color: Colors.black,
    //           //                 fontSize: 18,
    //           //                 fontWeight: FontWeight.w400,
    //           //               ),
    //           //             ),
    //           //             Text(
    //           //               "2 days ago",
    //           //               style: TextStyle(
    //           //                 color: ColorsManager.purple,
    //           //                 fontSize: 16,
    //           //                 fontWeight: FontWeight.w500,
    //           //               ),
    //           //             ),
    //           //           ],
    //           //         ),
    //           //       ),
    //           //     ],
    //           //   ),
    //           // ),
    //         ],
    //       ),
    //     );
    //   },
    // );

    return BlocBuilder<FriendCubit, FriendState>(
      builder: (context, friendState) {
        final cubit = FriendCubit.get(context);
        final requests = friendState.requests;

        // نحتاج الـ UserCubit هنا لكي نمرر اسمنا وبياناتنا عند قبول الطلب
        return BlocBuilder<UserCubit, UserState>(
          builder: (context, userState) {
            // استخراج بيانات المستخدم الحالي
            String myUsername = "";
            String myFullName = "";

            if (userState is GetUserSuccessState) {
              myUsername = userState.user.username ?? "";
              myFullName = userState.user.fullName ?? "";
            }

            return Scaffold(
              body: Column(
                children: [
                  // --- Header ---
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          Text(
                            "Friends Requests",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: ColorsManager.purple,
                            ),
                          ),
                          const Spacer(),
                          const Text(
                            "See All",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: ColorsManager.purple,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // --- Requests List ---
                  Expanded(
                    child: requests.isEmpty
                        ? const Center(child: Text("No friend requests yet."))
                        : ListView.builder(
                            itemCount: requests.length,
                            itemBuilder: (context, index) {
                              // تعريف متغير الطلب الحالي بناءً على الـ index
                              final currentRequest = requests[index];

                              return Container(
                                margin: const EdgeInsets.all(8),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.6),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      offset: const Offset(0, 6),
                                      blurRadius: 18,
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const CircleAvatar(
                                      radius: 32,
                                      child: Icon(
                                        Icons.person,
                                        color: ColorsManager.purple,
                                        size: 32,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            currentRequest
                                                .fromFullName, // يفضل عرض الاسم الكامل هنا
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Text(
                                            "@${currentRequest.fromUsername}",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // --- Accept Button ---
                                    InkWell(
                                      onTap: () {
                                        AuthStatesHelper.customToast(
                                          message: "you are now friends",
                                          context: context,
                                          color: ColorsManager.darkGreen,
                                        );

                                        // هنا نمرر الـ req المطلوب وبياناتنا
                                        cubit.acceptFriendRequest(
                                          req: currentRequest,
                                          myUsername: myUsername,
                                          myFullName: myFullName,
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(6),
                                        margin: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: ColorsManager.purple,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: const Text(
                                          "Accept",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ),

                                    // --- Decline Button ---
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      margin: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: ColorsManager.gray,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        "Decline",
                                        style: TextStyle(
                                          color: ColorsManager.purple,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

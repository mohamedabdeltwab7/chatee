import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/core/constants/colors_manager.dart';
import 'package:heyo/features/friends/presentation/manager/friend_cubit.dart';
import 'package:heyo/features/friends/presentation/widgets/friend_avatar.dart';
import '../../../user/data/models/user_model.dart';
import '../../../user/presentation/manager/user_cubit.dart';
import '../../data/models/user_preview_model.dart';
import '../widgets/friend_tile_card.dart';

class FriendsView extends StatelessWidget {
  const FriendsView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocBuilder<FriendCubit, FriendState>(
      builder: (context, friendState) {
        final cubit = FriendCubit.get(context);
        final friends = friendState.friends;
        final users = friendState.users;

        // بنستخدم BlocBuilder تاني داخلي للـ UserCubit علشان نجيب بيانات "أنا" (currentUser)
        return BlocBuilder<UserCubit, UserState>(
          builder: (context, userState) {
            UserModel? currentUser;
            bool isUserLoading = false;

            if (userState is GetUserSuccessState) {
              currentUser = userState.user;
            } else if (userState is GetUserLoadingState) {
              isUserLoading = true;
            }

            return Scaffold(
              body: Column(
                children: [
                  // --- قسم الأصدقاء (Friends) ---
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "Friends",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: size.height * 0.15,
                    child: friends.isEmpty
                        ? const Center(
                      child: Text(
                        "Your friends list is empty\nFind people and grow your network!",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: ColorsManager.purple),
                      ),
                    )
                        : ListView.builder(
                      itemCount: friends.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return FriendAvatar(
                          username: friends[index].fullName.split(" ").first,
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 8),

                  // --- قسم اكتشاف مستخدمين (Discover Users) ---
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "Discover Users",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),

                  // لو بيانات المستخدم لسه بتحمل بنظهر لودنج، غير كده بنظهر القائمة
                  isUserLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Expanded(
                    child: ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];

                        // الشرط ده معناه: لو الشخص حالته أي حاجة غير "none" (يعني صديق أو أنا باعتله) اخفيه
                        // ملحوظة: الشخص اللي "باعثلك" حالته حالياً في الكود هي none
                        // فعلشان تخفيه هو كمان، لازم الـ Cubit يكون عارف إنه "باعثلك"

                        if (user.status != FriendStatus.none) {
                          return const SizedBox.shrink();
                        }

                        return FriendTileCard(
                          status: user.status,
                          name: user.fullName ?? "",
                          username: user.username ?? "",
                          onTap: () {
                            if (currentUser == null) return;

                            if (user.status == FriendStatus.none) {
                              cubit.addFriendRequest(
                                friend: user,
                                myUsername: currentUser.username,
                                myFullName: currentUser.fullName,
                              );
                              cubit.markUserRequested(user.uid!);
                            }
                          },
                        );
                      },
                    )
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


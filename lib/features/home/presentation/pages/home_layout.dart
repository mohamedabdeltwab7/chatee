import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heyo/features/chat/presentation/manager/chat_cubit.dart';
import 'package:heyo/features/home/presentation/pages/home_view.dart';
import '../../../../core/constants/colors_manager.dart';
import '../../../friends/presentation/manager/friend_cubit.dart';
import '../../../friends/presentation/pages/friends_view.dart';
import '../../../notifications/presentation/pages/notifications_view.dart';
import '../../../user/presentation/manager/user_cubit.dart';
import '../../../user/presentation/pages/profile_view.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  void onBottomItemTap(int value) {
    currentIndex = value;
    setState(() {});
  }

  List<Widget> pages = [
    HomeView(),
    FriendsView(),
    NotificationsView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => UserCubit()..getCurrentUser()),
        BlocProvider(create: (context) => FriendCubit()..getFriends()..getAllUsers()..getFriends()..getFriendRequests()),
        BlocProvider(create: (context) => ChatCubit()..getMessages(receiverId: ""),)
      ],
      child: Scaffold(
        bottomNavigationBar: Container(
          margin: EdgeInsets.all(6),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                offset: Offset(0, 4),
                blurRadius: 18,
              ),
            ],
            color: ColorsManager.darkGreen,
            borderRadius: BorderRadius.circular(18),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: BottomNavigationBar(
              backgroundColor: ColorsManager.darkGreen.withOpacity(0.6),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey.withOpacity(0.99),
              currentIndex: currentIndex,
              onTap: onBottomItemTap,
              items: [
                navBarItem(Icons.message, "Chats"),
                navBarItem(CupertinoIcons.person_2_fill, "Friends"),
                navBarItem(Icons.notifications, "Notifications"),
                navBarItem(Icons.person_3_sharp, "Profile"),
              ],
            ),
          ),
        ),
        // floatingActionButton: FloatingActionButton(
        //   backgroundColor: ColorsManager.darkGreen,
        //     child: Icon(Icons.add , color: Colors.white,size: 30,),
        //     onPressed: (){
        //
        //     }),
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.transparent,
            title: Image.asset("assets/images/logo.png")),

        body: pages[currentIndex],
      ),
    );
  }
}

BottomNavigationBarItem navBarItem(IconData icon, String label) {
  return BottomNavigationBarItem(icon: Icon(icon, size: 30), label: label);
}

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../manager/friend_cubit.dart';
//
// class RequestsView extends StatelessWidget {
//   const RequestsView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => FriendCubit()..getFriendRequests(),
//       child: BlocBuilder<FriendCubit, FriendState>(
//         builder: (context, state) {
//           if (state is GetFriendRequestsLoadingState) {
//             return Center(child: CircularProgressIndicator());
//           }
//
//           if (state is GetFriendRequestsSuccessState) {
//             return Scaffold(
//               appBar: AppBar(title: Text("Friend Requests")),
//               body: ListView.builder(
//                 itemCount: state.requests.length,
//                 itemBuilder: (context, index) {
//                   final request = state.requests[index];
//
//                   return ListTile(
//                     title: Text(request.fromUsername),
//                     subtitle: Text(request.fromFullName),
//                     trailing: InkWell(
//                       onTap: () {
//                         FriendCubit.get(context).acceptFriendRequest(request);
//                       },
//                       child: Text(
//                         "accept",
//                         style: TextStyle(color: Colors.green , fontSize: 18),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             );
//           }
//
//           if (state is GetFriendRequestsErrorState) {
//             return Center(child: Text(state.message));
//           }
//
//           return SizedBox.shrink();
//         },
//       ),
//     );
//   }
// }

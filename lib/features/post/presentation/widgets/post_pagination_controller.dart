// import 'package:flutter/material.dart';
// import 'package:social_media/core/theme/colors.dart';
// import 'package:social_media/features/post/presentation/bloc/post_cubit.dart';
// import 'package:social_media/features/post/presentation/bloc/post_state.dart';

// Widget buildPaginationController(PostLoaded state, context) {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//       // Previous button
//       IconButton(
//         onPressed:
//             state.currentPage > 0
//                 ? () {
//                   context.read<PostCubit>().fetchNextPage(
//                     state.currentPage - 1,
//                   );
//                 }
//                 : null,
//         icon: Icon(
//           Icons.arrow_back_ios,
//           size: 20,
//           color: state.currentPage > 0 ? AppColor.primary : Colors.grey,
//         ),
//       ),

//       SizedBox(
//         width: MediaQuery.of(context).size.width * 0.34,
//         child: SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             children: [
//               ...List.generate(10, (index) {
//                 final currentPage = state.currentPage;
//                 final bool isCurrentPage = index == currentPage;
//                 return Container(
//                   margin: EdgeInsets.symmetric(horizontal: 4),
//                   child: InkWell(
//                     onTap: () {
//                       context.read<PostCubit>().fetchNextPage(index);
//                     },
//                     borderRadius: BorderRadius.circular(8),
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
//                       decoration: BoxDecoration(
//                         color:
//                             isCurrentPage
//                                 ? AppColor.primary
//                                 : Colors.transparent,
//                         borderRadius: BorderRadius.circular(8),
//                         border: Border.all(
//                           color:
//                               isCurrentPage
//                                   ? AppColor.primary
//                                   : Colors.grey.shade300,
//                           width: 1,
//                         ),
//                       ),
//                       child: Text(
//                         '${index + 1}',
//                         style: TextStyle(
//                           color:
//                               isCurrentPage ? Colors.white : AppColor.primary,
//                           fontWeight:
//                               isCurrentPage
//                                   ? FontWeight.bold
//                                   : FontWeight.normal,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//             ],
//           ),
//         ),
//       ),

//       // Next button
//       IconButton(
//         onPressed:
//             state.currentPage < 9
//                 ? () {
//                   context.read<PostCubit>().fetchNextPage(
//                     state.currentPage + 1,
//                   );
//                 }
//                 : null,
//         icon: Icon(
//           size: 20,
//           Icons.arrow_forward_ios,
//           color: state.currentPage < 9 ? AppColor.primary : Colors.grey,
//         ),
//       ),
//     ],
//   );
// }

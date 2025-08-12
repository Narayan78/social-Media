import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/theme/text_styles.dart';
import 'package:social_media/core/widgets/custom_error_widget.dart';
import 'package:social_media/features/post/domain/entities/comment_entity.dart';
import 'package:social_media/features/post/presentation/bloc/comment_cubit.dart';
import 'package:social_media/features/post/presentation/bloc/comment_state.dart';
import 'package:social_media/features/post/presentation/widgets/empty_post_widget.dart';

showCommentDetails(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder:
        (context) => BlocBuilder<CommentCubit, CommentState>(
          builder: (context, state) {
            if (state is CommentLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColor.primary),
              );
            } else if (state is CommentLoaded) {
              return _buildCommentList(context, state.comments);
            } else if (state is CommentError) {
              return buildErrorState(context, state.message);
            } else {
              return buildEmptyState();
            }
          },
        ),
  );
}

_buildCommentList(BuildContext context, List<CommentEntity> comments) {
  return DraggableScrollableSheet(
    initialChildSize: 0.7,
    maxChildSize: 0.9,
    minChildSize: 0.5,
    builder: (context, scrollController) {
      return Container(
        decoration: BoxDecoration(
          color: AppColor.neutralWhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 8, bottom: 16),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Text(
                    'Comments',
                    style: AppTextStyles.h3Medium.copyWith(
                      color: AppColor.neutralGreyDark,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${comments.length} ${comments.length == 1 ? 'comment' : 'comments'}',
                    style: AppTextStyles.h4Regular.copyWith(
                      color: AppColor.neutralGrey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Comments List
            Expanded(
              child:
                  comments.isEmpty
                      ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.chat_bubble_outline,
                              size: 48,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No comments yet',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                      : ListView.separated(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: comments.length,
                        separatorBuilder:
                            (context, index) => Divider(
                              height: 32,
                              color: AppColor.neutralGreyLight,
                            ),
                        itemBuilder: (context, index) {
                          final comment = comments[index];
                          return _buildCommentItem(comment);
                        },
                      ),
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildCommentItem(CommentEntity comment) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColor.informationLight,
            child: Text(
              comment.email.isNotEmpty ? comment.email[0].toUpperCase() : '?',
              style: AppTextStyles.h4Medium.copyWith(
                color: AppColor.information,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  comment.email,
                  style: AppTextStyles.h4Medium.copyWith(
                    color: AppColor.neutralGreyDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  comment.name,
                  style: AppTextStyles.bodyRegular.copyWith(
                    color: AppColor.neutralGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      // Comment body
      Padding(
        padding: const EdgeInsets.only(left: 50),
        child: Text(
          comment.body,
          style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.5),
        ),
      ),
    ],
  );
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:social_media/config/routes/route_name.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/theme/text_styles.dart';
import 'package:social_media/core/widgets/custom_error_widget.dart';
import 'package:social_media/core/widgets/dialog_message.dart';
import 'package:social_media/core/widgets/dialog_option.dart';
import 'package:social_media/features/post/domain/entities/post_entity.dart';
import 'package:social_media/features/post/presentation/bloc/comment_cubit.dart';
import 'package:social_media/features/post/presentation/bloc/post_cubit.dart';
import 'package:social_media/features/post/presentation/bloc/post_state.dart';
import 'package:social_media/features/post/presentation/widgets/action_button_widget.dart';
import 'package:social_media/features/post/presentation/widgets/empty_post_widget.dart';
import 'package:social_media/features/post/presentation/widgets/show_comment_list.dart';
import 'package:social_media/features/post/presentation/widgets/show_post_details.dart';

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  final ScrollController scrollController = ScrollController();

  @override
  initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        context.read<PostCubit>().fetchNextPage(
          ((context.read<PostCubit>().state) as PostLoaded).currentPage + 1,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.neutralGreyLight,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RouteName.createPostScreen);
        },
        backgroundColor: AppColor.primary,
        child: Icon(Icons.add, color: AppColor.neutralWhite, size: 30),
      ),
      appBar: AppBar(
        title: Text(
          'Posts',
          style: AppTextStyles.h3Medium.copyWith(color: AppColor.neutralWhite),
        ),
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.neutralWhite,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey[200]),
        ),
      ),
      body: BlocListener<PostCubit, PostState>(
        listener: (context, state) {
          if (state is PostDeleted) {
            SuccessDialog.show(
              context,
              title: "Post Deleted",
              message: "Post Deleted successfully",
              onButtonPressed: () {
                Navigator.pushNamed(context, RouteName.home);
              },
            );
          }
          if (state is PostError) {
            buildErrorState(context, state.message);
          }
          if (state is PostLoaded) {
            if (state.isFromLocalStorage) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('You are offline, showing cached posts.'),
                  duration: Duration(seconds: 5),
                ),
              );
            }
          }
        },
        child: BlocBuilder<PostCubit, PostState>(
          builder: (context, state) {
            if (state is PostLoading) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: AppColor.primary),
                    SizedBox(height: 16),
                    Text(
                      'Loading posts...',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              );
            } else if (state is PostLoaded) {
              context.read<PostCubit>().savePostOffLine(state.posts);
              if (state.posts.isEmpty) {
                return buildEmptyState();
              }
              return RefreshIndicator(
                backgroundColor: Colors.white,
                color: AppColor.primary,
                onRefresh: () async {
                  context.read<PostCubit>().fetchPosts();
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(16),
                        itemCount:
                            (state.currentPage + 1) * 10 > state.posts.length
                                ? state.posts.length
                                : (state.currentPage + 1) * 10,
                        itemBuilder: (context, index) {
                          index = index + state.currentPage * 10;
                          debugPrint(
                            "Check length :  ${(state.currentPage + 1) * 10 >= state.posts.length}",
                          );
                          final PostEntity post = state.posts[index];
                          return Slidable(
                            key: ValueKey(post.id),
                            closeOnScroll: true,
                            endActionPane: ActionPane(
                              extentRatio: 0.2,
                              motion: const ScrollMotion(),
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            RouteName.createPostScreen,
                                            arguments: {
                                              'post': post,
                                              'isEdit': true,
                                            },
                                          );
                                        },
                                        child: Container(
                                          width: 60,
                                          decoration: BoxDecoration(
                                            color: AppColor.information,
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(12),
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.edit,
                                                color: Colors.white,
                                              ),

                                              Text(
                                                'Edit',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          Slidable.of(context)?.close();
                                          showDeleteConfirmationDialog(
                                            context,
                                            () {
                                              context
                                                  .read<PostCubit>()
                                                  .deletePost(
                                                    post.id.toString(),
                                                  );
                                            },
                                          );
                                        },
                                        child: Container(
                                          width: 60,
                                          decoration: BoxDecoration(
                                            color: const Color.fromARGB(
                                              255,
                                              230,
                                              51,
                                              38,
                                            ),
                                            borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(12),
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.delete,
                                                color: Colors.white,
                                              ),

                                              Text(
                                                'Delete',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(height: 12),
                                  ],
                                ),
                              ],
                            ),
                            child: _buildPostCard(context, post, index),
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 5),
                  ],
                ),
              );
            } else if (state is PostError) {
              return buildErrorState(context, state.message);
            } else if (state is PostDeleting) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: AppColor.primary),
                    SizedBox(height: 16),
                    Text(
                      'Deleting post...',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              );
            } else {
              return buildEmptyState();
            }
          },
        ),
      ),
    );
  }

  Widget _buildPostCard(BuildContext context, PostEntity post, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, 2),
            blurRadius: 8,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            showPostDetails(context, post);
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Post title
                Text(
                  post.title,
                  style: AppTextStyles.h4Bold.copyWith(
                    color: AppColor.neutralGreyDark,
                  ),
                ),
                const SizedBox(height: 12),

                // Post body
                Text(
                  post.body,
                  textAlign: TextAlign.justify,
                  style: AppTextStyles.h4Regular.copyWith(
                    color: AppColor.neutralGrey,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),

                // Action buttons
                Row(
                  children: [
                    buildActionButton(
                      icon: Icons.comment_outlined,
                      label: 'Comment',
                      onTap: () {
                        context.read<CommentCubit>().fetchCommentsByPostId(
                          post.userId.toString(),
                        );
                        showCommentDetails(context);
                      },
                    ),
                    const SizedBox(width: 16),
                    buildActionButton(
                      icon: Icons.share_outlined,
                      label: 'Share',
                      onTap: () {
                        // Handle share action
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

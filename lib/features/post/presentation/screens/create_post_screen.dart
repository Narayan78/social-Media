import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/config/routes/route_name.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/theme/text_styles.dart';
import 'package:social_media/core/utils/form_validation.dart';
import 'package:social_media/core/widgets/custom_button.dart';
import 'package:social_media/core/widgets/custom_error_widget.dart';
import 'package:social_media/core/widgets/custom_textfield.dart';
import 'package:social_media/core/widgets/dialog_message.dart';
import 'package:social_media/features/post/domain/entities/post_entity.dart';
import 'package:social_media/features/post/presentation/bloc/post_cubit.dart';
import 'package:social_media/features/post/presentation/bloc/post_state.dart';

class CreatePostScreen extends StatelessWidget {
  final bool? isEdit;
  final PostEntity? post;
  // Controllers for the text fields
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  // formKey
  final GlobalKey<FormState> titleFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> contentFormKey = GlobalKey<FormState>();

  CreatePostScreen({super.key, this.isEdit = false, this.post});

  @override
  Widget build(BuildContext context) {
    titleController.text =
        isEdit != null && isEdit == true ? post?.title ?? '' : '';
    contentController.text =
        isEdit != null && isEdit == true ? post?.body ?? '' : '';
    return Scaffold(
      backgroundColor: AppColor.neutralWhite,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white, size: 18),
        title: Text(
          isEdit != null && isEdit == true ? "Update Post" : "Create Post",
          style: AppTextStyles.h3Medium.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocListener<PostCubit, PostState>(
        listener: (context, state) {
          if (state is PostCreated) {
            SuccessDialog.show(
              context,
              title:
                  isEdit != null && isEdit == true
                      ? "Post Updated"
                      : "Post Created",
              message:
                  isEdit != null && isEdit == true
                      ? "Post Updated Successfully"
                      : "Post created successfully",
              onButtonPressed: () {
                Navigator.pushNamed(context, RouteName.home);
              },
            );
          }
        },

        child: BlocBuilder<PostCubit, PostState>(
          builder: (context, state) {
            if (state is PostError) {
              return buildErrorState(context, state.message);
            }
            if (state is PostCreating) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: double.infinity),
                  CircularProgressIndicator(color: AppColor.primary),
                  const SizedBox(height: 10),
                  isEdit != null && isEdit == true
                      ? Text(
                        "Updating Post...",
                        style: AppTextStyles.h3Medium.copyWith(
                          color: AppColor.neutralGreyMedium,
                        ),
                      )
                      : Text("Creating Post...", style: AppTextStyles.h3Medium),
                ],
              );
            }
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Form(
                    key: titleFormKey,
                    child: customTextField(
                      maxLines: 2,
                      onChanged: (value) {
                        titleFormKey.currentState!.validate();
                      },
                      validator: Validator.validateRequiredField,
                      title: "Title",
                      controller: titleController,
                      context: context,
                      hintText: "Enter Post Title",
                    ),
                  ),
                  const SizedBox(height: 16),
                  Form(
                    key: contentFormKey,
                    child: customTextField(
                      onChanged: (value) {
                        titleFormKey.currentState!.validate();
                      },
                      validator: Validator.validateRequiredField,
                      title: "Content",
                      controller: contentController,
                      context: context,
                      hintText: "Enter Post Content",
                      maxLines: 5,
                    ),
                  ),

                  const SizedBox(height: 50),
                  customButton(
                    onPressed: () async {
                      if (titleFormKey.currentState!.validate() &&
                          contentFormKey.currentState!.validate()) {
                        isEdit != null && isEdit == true
                            ? await context.read<PostCubit>().editPost(
                              postId: post!.id,
                              userId: post!.userId,
                              title: titleController.text,
                              body: contentController.text,
                            )
                            : await context.read<PostCubit>().createPost(
                              body: contentController.text,
                              title: titleController.text,
                            );

                        if (state is PostCreated) {
                        } else if (state is PostError) {
                          buildErrorState(context, state.message);
                        }
                      }
                    },
                    text:
                        isEdit != null && isEdit == true
                            ? "Update Post"
                            : "Create Post",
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

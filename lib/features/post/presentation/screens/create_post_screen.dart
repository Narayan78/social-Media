import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/utils/form_validation.dart';
import 'package:social_media/core/widgets/custom_button.dart';
import 'package:social_media/core/widgets/custom_error_widget.dart';
import 'package:social_media/core/widgets/custom_textfield.dart';
import 'package:social_media/core/widgets/dialog_message.dart';
import 'package:social_media/features/post/presentation/bloc/post_cubit.dart';
import 'package:social_media/features/post/presentation/bloc/post_state.dart';

class CreatePostScreen extends StatelessWidget {
  // Controllers for the text fields
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  // formKey
  final GlobalKey<FormState> titleFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> contentFormKey = GlobalKey<FormState>();

  CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.neutralWhite,
      appBar: AppBar(
        title: Text(
          'Create Post',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocListener<PostCubit, PostState>(
        listener: (context, state) {
          if (state is PostCreated) {
            SuccessDialog.show(
              context,
              title: "Post Created",
              message: "Post created successfully",
              onPressed: () {
                Navigator.pop(context); // Close the dialog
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
              return Center(
                child: CircularProgressIndicator(color: AppColor.primary),
              );
            }
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Form(
                    key: titleFormKey,
                    child: customTextField(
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
                        await context.read<PostCubit>().createPost(
                          body: contentController.text,
                          title: titleController.text,
                        );

                        if (state is PostCreated) {
                        } else if (state is PostError) {
                          buildErrorState(context, state.message);
                        }
                      }
                    },
                    text: "Create Post",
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

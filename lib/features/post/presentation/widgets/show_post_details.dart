import 'package:flutter/material.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/theme/text_styles.dart';
import 'package:social_media/features/post/domain/entities/post_entity.dart';

void showPostDetails(BuildContext context, PostEntity post) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder:
        (context) => DraggableScrollableSheet(
          initialChildSize: 0.5,
          maxChildSize: 0.7,
          minChildSize: 0.4,
          builder: (context, scrollController) {
            return Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 8, bottom: 12),
                      width: 50,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),

                    Expanded(
                      child: SingleChildScrollView(
                        controller: scrollController,
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              post.title,
                              style: AppTextStyles.h3Medium.copyWith(
                                color: AppColor.neutralGreyDark,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              post.body,
                              textAlign: TextAlign.justify,
                              style: AppTextStyles.h4Regular.copyWith(
                                color: AppColor.neutralGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
  );
}

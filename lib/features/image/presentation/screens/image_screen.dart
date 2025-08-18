import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/theme/text_styles.dart';
import 'package:social_media/core/widgets/custom_textfield.dart';
import 'package:social_media/features/image/presentation/bloc/pixabay_image_cubit.dart';
import 'package:social_media/features/image/presentation/bloc/pixabay_image_state.dart';
import 'package:social_media/features/image/presentation/widgets/build_image_widget.dart';

class ImageScreen extends StatefulWidget {
  const ImageScreen({super.key});

  @override
  State<ImageScreen> createState() => _ImageScreenState();
}

class _ImageScreenState extends State<ImageScreen> {
  final TextEditingController searchQueryController = TextEditingController();
  final List<String> placeholderImages = List.generate(
    10,
    (index) => 'https://picsum.photos/300/300?random=$index',
  );

  @override
  void dispose() {
    searchQueryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.neutralGreyLight,
      appBar: AppBar(
        title: Text(
          'Images Search',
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
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width - 90,
                  child: customTextField(
                    controller: searchQueryController,
                    context: context,
                    hintText: 'Search for images',
                  ),
                ),
                const SizedBox(width: 8),

                SizedBox(
                  width: 50,
                  height: 50,
                  child: InkWell(
                    onTap: () {
                      final query = searchQueryController.text.trim();
                      if (query.isNotEmpty) {
                        context.read<PixabayImageCubit>().fetchImages(query);
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColor.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.search, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            BlocBuilder<PixabayImageCubit, PixabayImageState>(
              builder: (context, state) {
                if (state is PixabayImageLoading) {
                  return Column(
                    children: [
                      const Center(child: CircularProgressIndicator()),
                    ],
                  );
                } else if (state is PixabayImageError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: AppTextStyles.h3Medium.copyWith(
                        color: AppColor.neutralWhite,
                      ),
                    ),
                  );
                } else if (state is PixabayImageLoaded) {
                  return Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                            childAspectRatio: 0.85,
                          ),
                      itemCount: state.imageData.hits.length,
                      itemBuilder: (context, index) {
                        return buildImageCard(
                          state.imageData.hits[index].largeImageURL,
                          index,
                          context,
                          comments: state.imageData.hits[index].comments,
                          likes: state.imageData.hits[index].likes,
                        );
                      },
                    ),
                  );
                }
                return Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.85,
                        ),
                    itemCount: placeholderImages.length,
                    itemBuilder: (context, index) {
                      return buildImageCard(
                        placeholderImages[index],
                        index,
                        context,
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

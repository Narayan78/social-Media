import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/core/theme/colors.dart';
import 'package:social_media/core/theme/text_styles.dart';
import 'package:social_media/features/image/presentation/screens/image_screen.dart';
import 'package:social_media/features/index/bloc/index_cubit.dart';
import 'package:social_media/features/index/bloc/index_state.dart';
import 'package:social_media/features/post/presentation/screens/show_post_screen.dart';

class IndexScreen extends StatefulWidget {
  const IndexScreen({super.key});

  @override
  State<IndexScreen> createState() => _IndexScreenState();
}

// Make these constants and move outside the class
const List<IconData> _icons = [Icons.home, Icons.image];
const List<String> _labels = ["Home", "Images"];

class _IndexScreenState extends State<IndexScreen> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColor.primary,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    return BlocProvider(
      create: (context) => IndexCubit(),
      child: BlocBuilder<IndexCubit, IndexState>(
        builder: (context, state) {
          return SafeArea(
            child: Scaffold(
              backgroundColor: Colors.white,
              bottomNavigationBar: Container(
                color: AppColor.neutralGreyLight,
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 10,
                    left: 15,
                    right: 15,
                  ),
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColor.primary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(_icons.length, (index) {
                        return _buildTabItem(
                          context,
                          index,
                          state.currentIndex,
                        );
                      }),
                    ),
                  ),
                ),
              ),
              body: IndexedStack(
                index: state.currentIndex,
                children: const [PostPage(), ImageScreen()],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabItem(BuildContext context, int index, int currentIndex) {
    final bool isSelected = currentIndex == index;

    return InkWell(
      onTap: () {
        context.read<IndexCubit>().changeIndex(index);
      },
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 15 : 5,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          // mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _icons[index],
              color: isSelected ? AppColor.primary : Colors.white,
              size: 24,
            ),
            if (isSelected && _labels[index].isNotEmpty) ...[
              const SizedBox(width: 6),
              Text(
                _labels[index],
                style: AppTextStyles.h4Medium.copyWith(color: AppColor.primary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

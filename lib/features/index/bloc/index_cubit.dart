import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media/features/index/bloc/index_state.dart';

class IndexCubit extends Cubit<IndexState> {
  IndexCubit() : super(const IndexState(currentIndex: 0)); // Use const

  void changeIndex(int index) {
    // Add bounds checking for safety
    if (index < 0 || index >= 2) {
      debugPrint('Invalid index: $index');
      return;
    }
    
    debugPrint('Changing index from ${state.currentIndex} to: $index');
    emit(state.copyWith(currentIndex: index));
  }
}
import 'package:equatable/equatable.dart';

class IndexState extends Equatable {
  final int currentIndex;

  const IndexState({required this.currentIndex});

  @override
  List<Object> get props => [currentIndex];

  IndexState copyWith({int? currentIndex}) {
    return IndexState(currentIndex: currentIndex ?? this.currentIndex);
  }
}

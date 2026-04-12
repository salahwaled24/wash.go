part of 'layout_cubit.dart';

class LayoutState {
  final int currentIndex;

  const LayoutState({this.currentIndex = 2}); // default = Home (center)

  LayoutState copyWith({int? currentIndex}) {
    return LayoutState(
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LayoutState &&
          runtimeType == other.runtimeType &&
          currentIndex == other.currentIndex;

  @override
  int get hashCode => currentIndex.hashCode;
}

part of 'food_bottom_bar_cubit.dart';

 class FoodBottomBarState extends Equatable {
  final bool isLoading;
  final int currentSelectedScreenIndex;
  const FoodBottomBarState({
    this.isLoading = false,
    required this.currentSelectedScreenIndex,
  });

  @override
  List<Object> get props => [isLoading, currentSelectedScreenIndex];

  FoodBottomBarState copyWith({
    bool? isLoading,
    int? currentSelectedScreenIndex,
  }) {
    return FoodBottomBarState(
      isLoading: isLoading ?? false,
      currentSelectedScreenIndex:
          currentSelectedScreenIndex ?? this.currentSelectedScreenIndex,
    );
  }
}



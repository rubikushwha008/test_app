part of 'pick_drop_bottom_cubit.dart';


 class PickDropBottomState extends Equatable {
  final bool isLoading;
  final int currentSelectedScreenIndex;
  const PickDropBottomState({
    this.isLoading = false,
    required this.currentSelectedScreenIndex,
  });

  @override
  List<Object> get props => [isLoading, currentSelectedScreenIndex];

  PickDropBottomState copyWith({
    bool? isLoading,
    int? currentSelectedScreenIndex,
  }) {
    return PickDropBottomState(
      isLoading: isLoading ?? false,
      currentSelectedScreenIndex:
          currentSelectedScreenIndex ?? this.currentSelectedScreenIndex,
    );
  }
}




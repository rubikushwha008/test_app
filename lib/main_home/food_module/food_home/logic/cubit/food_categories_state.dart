part of 'food_categories_cubit.dart';

 class FoodCategoriesState extends Equatable {
    final String? error;
  final bool dataLoading;
  final FoodCategoriesResponseModel? foodCategoriesResponseModel;
  const FoodCategoriesState({
    this.error,
    this.dataLoading = false,
    this.foodCategoriesResponseModel,
  });

  @override
  List<Object?> get props => [
        error,
        dataLoading,
        foodCategoriesResponseModel,
      ];

      FoodCategoriesState copyWith({
    String? error,
    bool? dataLoading,
    FoodCategoriesResponseModel? foodCategoriesResponseModel,
  }) {
    return FoodCategoriesState(
      error: error,
      dataLoading: dataLoading ?? false,
      foodCategoriesResponseModel:
          foodCategoriesResponseModel ?? this.foodCategoriesResponseModel,
    );
  }
}



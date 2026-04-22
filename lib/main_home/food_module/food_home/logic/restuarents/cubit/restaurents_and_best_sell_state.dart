part of 'restaurents_and_best_sell_cubit.dart';

 class RestaurentsAndBestSellState extends Equatable {
  final String? errorDeals;
  final String? errorRestaurents;
  final String? errorBestSell;
   final bool dataLoadingDeals;
   final bool dataLoadingBestSell;
  

   final DealsRestaurentHomeResponseModel? dealsRestaurentHomeResponseModel;
   final BestSellingRestaurentTestResponseModel? bestSellingRestaurentTestResponseModel;

 

  const RestaurentsAndBestSellState({
    this.errorDeals,
    this.errorRestaurents,
    this.errorBestSell,

    this.dataLoadingDeals = false,
    this.dataLoadingBestSell = false,

    this.dealsRestaurentHomeResponseModel,
    this.bestSellingRestaurentTestResponseModel,
  

  });


  @override
  List<Object?> get props => [
        errorDeals,
        errorBestSell,
        errorRestaurents,

        dataLoadingDeals,
        dataLoadingBestSell,


        dealsRestaurentHomeResponseModel,
        bestSellingRestaurentTestResponseModel,

      ];
   

      RestaurentsAndBestSellState copyWith({
      String? errorDeals,
      String? errorRestaurents,
      String? errorBestSell,
      String? errorMoreRestaurents,
      bool? dataLoadingDeals,
      bool? dataLoadingBestSell,
      bool? dataMoreRestoLoading,

      DealsRestaurentHomeResponseModel? dealsRestaurentHomeResponseModel,
      BestSellingRestaurentTestResponseModel? bestSellingRestaurentTestResponseModel,
       MoreRestaurentResponseModel? moreRestaurentResponseModel,

      }) {
    return RestaurentsAndBestSellState(
      errorDeals: errorDeals,
      errorRestaurents: errorRestaurents ,
      errorBestSell: errorBestSell ,
      dataLoadingDeals: dataLoadingDeals ?? false,
      dataLoadingBestSell: dataLoadingBestSell ?? false,
      dealsRestaurentHomeResponseModel: dealsRestaurentHomeResponseModel ??
          this.dealsRestaurentHomeResponseModel,
          bestSellingRestaurentTestResponseModel: bestSellingRestaurentTestResponseModel ??
          this.bestSellingRestaurentTestResponseModel,
   
      
    );
  }
}


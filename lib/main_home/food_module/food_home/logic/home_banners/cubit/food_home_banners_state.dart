part of 'food_home_banners_cubit.dart';

class FoodHomeBannersState extends Equatable {
  final String? error;
  final bool dataLoadingFirst;
  final bool dataLoadingSecond;

  final FoodHomeBannersTopListModel foodHomeBannersTopListModel;
  final FoodHomeBannersSecondListModel foodHomeBannersSecondListModel;
  final MembershipBannerModel? memberBannerModel;
  final bool memberBannerLoad;
  final HomePageSupportModel homePageSupportModel;
  final bool supportLoad;
  const FoodHomeBannersState(
      {this.error,
      this.dataLoadingFirst = false,
      this.dataLoadingSecond = false,
      required this.foodHomeBannersTopListModel,
      required this.foodHomeBannersSecondListModel,
      this.memberBannerModel,
      required this.homePageSupportModel,
      this.supportLoad = false,
      this.memberBannerLoad = false});

  @override
  List<Object?> get props => [
        error,
        dataLoadingFirst,
        dataLoadingSecond,
        foodHomeBannersTopListModel,
        foodHomeBannersSecondListModel,
        memberBannerModel,
        homePageSupportModel,
        supportLoad,
        memberBannerLoad
      ];

  FoodHomeBannersState copyWith(
      {String? error,
      bool? dataLoadingFirst,
      bool? dataLoadingSecond,
      bool? requestLoading,
      bool? requestSuccess,
      FoodHomeBannersTopListModel? foodHomeBannersTopListModel,
      FoodHomeBannersSecondListModel? foodHomeBannersSecondListModel,
      HomePageSupportModel? homePageSupportModel,
      MembershipBannerModel? memberBannerModel,
      bool? supportLoad,
      bool? memberBannerLoad}) {
    return FoodHomeBannersState(
        error: error,
        dataLoadingFirst: dataLoadingFirst ?? false,
        dataLoadingSecond: dataLoadingSecond ?? false,
        foodHomeBannersTopListModel:
            foodHomeBannersTopListModel ?? this.foodHomeBannersTopListModel,
        foodHomeBannersSecondListModel: foodHomeBannersSecondListModel ??
            this.foodHomeBannersSecondListModel,
        homePageSupportModel: homePageSupportModel ?? this.homePageSupportModel,
        memberBannerModel: memberBannerModel ?? this.memberBannerModel,
        supportLoad: supportLoad ?? false,
        memberBannerLoad: memberBannerLoad ?? false);
  }
}

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/home_second_banners.dart';
import 'package:willcartfood/main_home/food_module/food_home/models/home_top_banners_model.dart';
import 'package:willcartfood/main_home/food_module/food_home/repository/food_home_repository.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

import '../../../models/home_page_support_model.dart';
import '../../../models/membership_banner_model.dart';

part 'food_home_banners_state.dart';

class FoodHomeBannersCubit extends Cubit<FoodHomeBannersState> {
  final FoodHomeRepository foodHomeRepository;
  FoodHomeBannersCubit(this.foodHomeRepository)
      : super(FoodHomeBannersState(
          foodHomeBannersTopListModel: FoodHomeBannersTopListModel(
              topBannersList: [], userappHomeScreen: ''),
          foodHomeBannersSecondListModel: FoodHomeBannersSecondListModel(
            topBannersSecondList: [],
          ),
          homePageSupportModel: HomePageSupportModel(
              errCode: '',
              data: HomePageData(contactNumber: '', whatsappContactNumber: '')),
        ));

  Future<void> fetchMemberBanner() async {
    try {
      // if (state.homeBannersTestListModel.topBannersList.isEmpty) {
      //   emit(state.copyWith(dataLoading: true));
      // }
      emit(state.copyWith(memberBannerLoad: true));
      final homeFirstBanners = await foodHomeRepository.fetchMemberBanner();
      emit(state.copyWith(memberBannerModel: homeFirstBanners));
      print("MEMMME ${state.memberBannerModel!.data.image}");
      return;
    } catch (e) {
      emit(state.copyWith());
      // ThemeToast.errorToast(e.toString());
      return;
    }
  }

  Future<void> fetchHomePageSupport() async {
    try {
      // if (state.homeBannersTestListModel.topBannersList.isEmpty) {
      //   emit(state.copyWith(dataLoading: true));
      // }
      emit(state.copyWith(supportLoad: true));
      final supportModel = await foodHomeRepository.fetchHomeSupport();
      emit(state.copyWith(homePageSupportModel: supportModel));
      return;
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast('supportModel ${e.toString()}');
      return;
    }
  }

  Future<void> fetchFirstHomeBanners() async {
    try {
      // if (state.homeBannersTestListModel.topBannersList.isEmpty) {
      //   emit(state.copyWith(dataLoading: true));
      // }
      emit(state.copyWith(dataLoadingFirst: true));
      final homeFirstBanners =
          await foodHomeRepository.featchFoodHomeTopBanners();
      emit(state.copyWith(foodHomeBannersTopListModel: homeFirstBanners));
      return;
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast('fetchFirstHomeBanners ${e.toString()}');
      return;
    }
  }

  Future<void> fetchSecondHomeBanners() async {
    try {
      // if (state.homeBannersTestListModel.topBannersList.isEmpty) {
      //   emit(state.copyWith(dataLoading: true));
      // }
      emit(state.copyWith(dataLoadingSecond: true));
      final homeSecondBanners =
          await foodHomeRepository.featchFoodHomeSecondBanners();
      emit(state.copyWith(foodHomeBannersSecondListModel: homeSecondBanners));
      return;
    } catch (e) {
      emit(state.copyWith());
      ThemeToast.errorToast('fetchSecondHomeBanners ${e.toString()}');
      return;
    }
  }
}

class ImageSliderCubit extends Cubit<int> {
  ImageSliderCubit() : super(0);
  void addSlide(int value) {
    emit(value);
  }
}

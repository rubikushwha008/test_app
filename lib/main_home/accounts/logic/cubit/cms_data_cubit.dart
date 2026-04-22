import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/accounts/models/cancel_policy_model.dart';
import 'package:willcartfood/main_home/accounts/models/cms_data_model.dart';
import 'package:willcartfood/main_home/accounts/models/faqs_model.dart';
import 'package:willcartfood/main_home/accounts/models/previcy_policy.dart';
import 'package:willcartfood/main_home/accounts/models/terms_and_conditons_model.dart';
import 'package:willcartfood/main_home/accounts/repository/cms_data_repository.dart';

part 'cms_data_state.dart';

class CmsDataCubit extends Cubit<CmsDataState> {
  final CmsDataRepository cmsDataRepository;
  CmsDataCubit(this.cmsDataRepository)
      : super(CmsDataState(
            faqResponseModel: FaqResponseModel(data: [], message: '')));

  Future<void> fetchFaqsInfo() async {
    try {
      emit(state.copyWith(dataLoading: true));
      final faqResponseModel = await cmsDataRepository.featchFaqsData();

      //Emit state to store initial data
      emit(state.copyWith(
        faqResponseModel: faqResponseModel,
      ));

      return;
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(error: e.toString()));
      return;
    }
  }

  Future<void> fetchCmsInfo() async {
    try {
      emit(state.copyWith(aboutUsDataLoading: true));
      final aboutUsResponse = await cmsDataRepository.featchAboutUsData();

      //Emit state to store initial data
      emit(state.copyWith(
        aboutUsResponse: aboutUsResponse,
      ));

      return;
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(aboutUserror: e.toString()));
      return;
    }
  }

  Future<void> fetchTermsAndCondiInfo() async {
    try {
      emit(state.copyWith(termsDataLoading: true));
      final termsAndCondiResponseModel =
          await cmsDataRepository.featchTermsAndConditions();

      //Emit state to store initial data
      emit(state.copyWith(
        termsAndCondiResponseModel: termsAndCondiResponseModel,
      ));

      return;
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(termserror: e.toString()));
      return;
    }
  }

  Future<void> fetchPrevicyPolicyInfo() async {
    try {
      emit(state.copyWith(privacyDataLoading: true));
      final privacyPolicyResponseModel =
          await cmsDataRepository.featchPrivacyPolicyConditions();

      //Emit state to store initial data
      emit(state.copyWith(
        privacyPolicyResponseModel: privacyPolicyResponseModel,
      ));

      return;
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(privacyerror: e.toString()));
      return;
    }
  }

  Future<void> fetchCancelPolicyInfo() async {
    try {
      emit(state.copyWith(cancelDataLoading: true));
      final cancelPolicyResponseModel =
          await cmsDataRepository.featchCancellationPolicy();

      //Emit state to store initial data
      emit(state.copyWith(
        cancelPolicyResponseModel: cancelPolicyResponseModel,
      ));

      return;
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(cancelerror: e.toString()));
      return;
    }
  }

  Future<void> featchPricingPolicy() async {
    try {
      emit(state.copyWith(cancelDataLoading: true));
      final cancelPolicyResponseModel =
          await cmsDataRepository.featchPricingPolicy();

      //Emit state to store initial data
      emit(state.copyWith(
        cancelPolicyResponseModel: cancelPolicyResponseModel,
      ));

      return;
    } catch (e) {
      if (isClosed) {
        return;
      }
      emit(state.copyWith(cancelerror: e.toString()));
      return;
    }
  }

  void updateCurrentIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }
}

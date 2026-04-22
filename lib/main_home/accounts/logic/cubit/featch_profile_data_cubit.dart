import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/main_home/accounts/models/profile_data_model_for_appbar.dart';
import 'package:willcartfood/main_home/accounts/repository/account_details_repository.dart';

part 'featch_profile_data_state.dart';

class FeatchProfileDataCubit extends Cubit<FeatchProfileDataState> {
  final ProfileDataRepository profileDataRepository;
  FeatchProfileDataCubit(this.profileDataRepository)
      : super(FeatchProfileDataState(
            profileDataModel: CustomerResponseAppBarModel(
                id: '',
                customerName: 'G',
                email: 'guest user',
                mobile: 'guest user',
                accessToken: '',
                currentWalletAmount: '',
                image: '',
                isMembershipTaken: '')));
  Future<void> featchProfileDataNew({bool showLoading = true}) async {
    print("hereee");
    try {
      if (showLoading) {
        emit(state.copyWith(dataLoading: true));
      }
      final customerDetails = await profileDataRepository.featchProfileData();
      emit(state.copyWith(
        profileDataModel: customerDetails,
      ));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> updateProfile(
      String customerName, String alternateMobile, String emailAddress) async {
    try {
      emit(state.copyWith(updateLoading: true));

      final isProfileUpdated = await profileDataRepository.updateProfileData(
          customerName: customerName,
          alternateMobile: alternateMobile,
          emailAddress: emailAddress);
      emit(state.copyWith(
        isProfileUpdated: isProfileUpdated,
      ));
      featchProfileDataNew(showLoading: false);
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> deleteAccount() async {
    try {
      emit(state.copyWith(deleteLoading: true));

      final isDeleteAccount = await profileDataRepository.deleteAccount();
      emit(state.copyWith(
        isDeleteAccount: isDeleteAccount,
      ));
      featchProfileDataNew(showLoading: false);
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }
}

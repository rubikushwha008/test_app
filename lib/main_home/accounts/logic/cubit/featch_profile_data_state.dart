part of 'featch_profile_data_cubit.dart';

class FeatchProfileDataState extends Equatable {
  final bool dataLoading;
  final bool updateLoading;
  final bool isProfileUpdated;
  final bool deleteLoading;
  final bool isDeleteAccount;

  final String? error;
  final CustomerResponseAppBarModel profileDataModel;
  const FeatchProfileDataState({
    this.dataLoading = false,
    this.updateLoading = false,
    this.isProfileUpdated = false,
    this.deleteLoading = false,
    this.isDeleteAccount = false,

    this.error,
    required this.profileDataModel,
  });

  @override
  List<Object?> get props =>
      [dataLoading, updateLoading, isProfileUpdated,deleteLoading,
        isDeleteAccount, error, profileDataModel];

  FeatchProfileDataState copyWith({
    bool? dataLoading,
    bool? updateLoading,
    bool? isProfileUpdated,
    bool? deleteLoading,
    bool? isDeleteAccount,

    String? error,
    CustomerResponseAppBarModel? profileDataModel,
  }) {
    return FeatchProfileDataState(
      dataLoading: dataLoading ?? false,
      updateLoading: updateLoading ?? false,
      isProfileUpdated: isProfileUpdated ?? false,
      deleteLoading: deleteLoading ?? false,
      isDeleteAccount: isDeleteAccount ?? false,
      error: error,
      profileDataModel: profileDataModel ?? this.profileDataModel,
    );
  }
}

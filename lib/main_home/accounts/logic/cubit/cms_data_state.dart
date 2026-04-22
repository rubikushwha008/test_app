part of 'cms_data_cubit.dart';

 // ignore: must_be_immutable
 class CmsDataState extends Equatable {
  final bool dataLoading;
  final bool aboutUsDataLoading;
  final bool termsDataLoading;
  final bool privacyDataLoading;
  final bool cancelDataLoading;


  final String? error;
  final String? aboutUserror;
  final String? termserror;
  final String? privacyerror;
  final String? cancelerror;


   int currentIndex;
  final FaqResponseModel faqResponseModel;
  final AboutUsResponse?  aboutUsResponse;
  final TermsAndCondiResponseModel?  termsAndCondiResponseModel;
  final PrivacyPolicyResponseModel?  privacyPolicyResponseModel;
  final CancelPolicyResponseModel?  cancelPolicyResponseModel;

  

  

  
   CmsDataState({
    this.dataLoading = false,
    this.aboutUsDataLoading = false,
    this.termsDataLoading = false,
    this.privacyDataLoading = false,
    this.cancelDataLoading = false,


    this.error,
    this.aboutUserror,
    this.termserror,
    this.privacyerror,
    this.cancelerror,


    this.currentIndex=0,
    required this.faqResponseModel,
    this.aboutUsResponse,
    this.termsAndCondiResponseModel,
    this.privacyPolicyResponseModel,
    this.cancelPolicyResponseModel,



  });

  @override
  List<Object?> get props => [faqResponseModel,aboutUsResponse,
        termsAndCondiResponseModel,
        privacyPolicyResponseModel,
        cancelPolicyResponseModel,dataLoading,aboutUsDataLoading,termsDataLoading,privacyDataLoading,cancelDataLoading, error,
        aboutUserror,
        termserror,
        privacyerror,
        cancelerror,currentIndex];

   CmsDataState copyWith({
    bool? dataLoading,
    bool? aboutUsDataLoading,
    bool? termsDataLoading,
    bool? privacyDataLoading,
    bool? cancelDataLoading,


    String? error,
    String? aboutUserror,
    String? termserror,
    String? privacyerror,
    String? cancelerror,


    int? currentIndex,
    FaqResponseModel? faqResponseModel,
    AboutUsResponse? aboutUsResponse,
    TermsAndCondiResponseModel? termsAndCondiResponseModel,
    PrivacyPolicyResponseModel? privacyPolicyResponseModel,
    CancelPolicyResponseModel? cancelPolicyResponseModel,

  }) {
    return CmsDataState(
      dataLoading: dataLoading ?? false,
      aboutUsDataLoading: aboutUsDataLoading ?? false,
      termsDataLoading: termsDataLoading ?? false,
      privacyDataLoading: privacyDataLoading ?? false,
      cancelDataLoading: cancelDataLoading ?? false,


      error: error,
      aboutUserror: aboutUserror,
      termserror: termserror,
      privacyerror: privacyerror,
      cancelerror: cancelerror,


      currentIndex: currentIndex??0,
      faqResponseModel: faqResponseModel ?? this.faqResponseModel,
      aboutUsResponse: aboutUsResponse ?? this.aboutUsResponse,
      termsAndCondiResponseModel: termsAndCondiResponseModel ?? this.termsAndCondiResponseModel,
      privacyPolicyResponseModel: privacyPolicyResponseModel ?? this.privacyPolicyResponseModel,
      cancelPolicyResponseModel:
          cancelPolicyResponseModel ?? this.cancelPolicyResponseModel,




    );
  }
}


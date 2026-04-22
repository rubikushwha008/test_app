// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'login_bloc.dart';

class LoginState extends Equatable {


  //Verify Phone
  final bool phoneVerifyLoading;
  final bool phoneVerified;


  //SignUp
  final bool signupLoading;
  final bool signupCompleted;

  //Login
  final bool loginLoading;
  final bool loginCompleted;

  //OTP
  final bool sendOTPLoading;
  final bool verifyOTPLoading;
  final bool otpVerified;
  final bool failedOTPVerification;
  final bool otpResent;
  /// guest user
  final bool isGuest;
  

  const LoginState({
    this.phoneVerifyLoading = false,
    this.phoneVerified= false,
    this.sendOTPLoading = false,
    this.verifyOTPLoading = false,
    this.otpVerified = false,
    this.failedOTPVerification = false,
    this.otpResent = false,
    this.loginLoading = false,
    this.loginCompleted = false,
    this.signupLoading = false,
    this.signupCompleted = false,
    this.isGuest = false,

  });

  @override
  List<Object?> get props => [
        phoneVerifyLoading,
        phoneVerified,
        sendOTPLoading,
        verifyOTPLoading,
        otpVerified,
        otpResent,
        failedOTPVerification,
        loginLoading,
        loginCompleted,
        signupLoading,
        signupCompleted,
        isGuest,
      ];

  LoginState copyWith({
    bool? phoneVerifyLoading,
    bool? phoneVerified,
    bool? sendOTPLoading,
    bool? verifyOTPLoading,
    bool? otpVerified,
    bool? otpResent,
    bool? failedOTPVerification,
    bool? loginLoading,
    bool? loginCompleted,
    bool? signupLoading,
    bool? signupCompleted,
    bool? forgotPasswordOTPverified,
    bool? forgotPasswordRequestSent,
    bool? isGuest,

  }) {
    return LoginState(
      phoneVerifyLoading: phoneVerifyLoading ?? false,
      phoneVerified: phoneVerified?? false,
      sendOTPLoading: sendOTPLoading ?? false,
      verifyOTPLoading: verifyOTPLoading ?? false,
      otpVerified: otpVerified ?? false,
      otpResent: otpResent ?? false,
      failedOTPVerification: failedOTPVerification ?? false,
      loginLoading: loginLoading ?? false,
      loginCompleted: loginCompleted ?? false,
      signupLoading: signupLoading ?? false,
      signupCompleted: signupCompleted ?? false,
      isGuest: isGuest ?? false,

    );
  }
}

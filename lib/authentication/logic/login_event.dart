// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}

class RegisterUser extends LoginEvent {
  final RegisterUserModel registerUserModel;
  const RegisterUser(
    this.registerUserModel,
  );
  @override
  List<Object> get props => [registerUserModel];
}

class LogInUser extends LoginEvent {
  final String phoneNumber;
  final String password;

  const LogInUser({
    required this.phoneNumber,
    required this.password,
  });
  @override
  List<Object> get props => [phoneNumber, password];
}

class VerifyMobileNumber extends LoginEvent {
  final String phoneNumber;

  const VerifyMobileNumber({
    required this.phoneNumber,
  });
  @override
  List<Object> get props => [phoneNumber];
}

class ResendOTP extends LoginEvent {
  final String phoneNumber;

  const ResendOTP({
    required this.phoneNumber,
  });
  @override
  List<Object> get props => [phoneNumber];
}

class ForgotPassword extends LoginEvent {
  final String userName;
  const ForgotPassword({
    required this.userName,
  });
  @override
  List<Object> get props => [userName];
}

class VerifyOTP extends LoginEvent {
  final String otp;
  final String phoneNumber;
  final bool isForgotPassword;
  final String fromRoute;

  const VerifyOTP(
      {required this.otp,
      required this.phoneNumber,
      this.isForgotPassword = false,
      required this.fromRoute});
  @override
  List<Object> get props => [otp, phoneNumber, isForgotPassword];
}

class ChangePassword extends LoginEvent {
  final String newPassword;
  final String userName;
  const ChangePassword({
    required this.newPassword,
    required this.userName,
  });
  @override
  List<Object> get props => [newPassword, userName];
}

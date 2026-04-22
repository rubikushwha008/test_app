import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:willcartfood/authentication/logic/authentication_bloc/authentication_bloc.dart';
import 'package:willcartfood/authentication/models/authenticated_user_details.dart';
import 'package:willcartfood/authentication/models/register_user_model.dart';
import 'package:willcartfood/authentication/repository/auth_repository.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthenticationBloc authenticationBloc;
  final AuthRepository authRepository;
  LoginBloc({
    required this.authRepository,
    required this.authenticationBloc,
  }) : super(const LoginState()) {
    on<LoginEvent>((event, emit) async {
      //Verify mobile number and if the number is verified,
      //then emit the state with phoneVerified as true to show the otp verification screen
      if (event is VerifyMobileNumber) {
        try {
          emit(state.copyWith(phoneVerifyLoading: true));
          final phoneVerified = await authRepository.verifyMobileNumber(
              phonenumber: event.phoneNumber);

          emit(state.copyWith(phoneVerified: phoneVerified));
          return;
        } catch (e) {
          emit(state.copyWith());
          ThemeToast.errorToast(e.toString());
          return;
        }
      } else if (event is RegisterUser) {
        try {
          emit(state.copyWith(signupLoading: true));
          await authRepository.registerUser(event.registerUserModel);
          emit(state.copyWith(signupCompleted: true));
        } catch (e) {
          emit(state.copyWith());
          ThemeToast.errorToast(e.toString());
        }
      } //This verify otp event will handle both regular and forgot password otp verification
      else if (event is VerifyOTP) {
        try {
          emit(state.copyWith(verifyOTPLoading: true));
          if (event.fromRoute == 'login') {
            final authenticatedUserDetails = await authRepository.verifyOTP(
              otp: event.otp,
              phonenumber: event.phoneNumber,
            );
            await login(authenticatedUserDetails);
          } else {
            final authenticatedUserDetails =
                await authRepository.verifyRegisterOTP(
              otp: event.otp,
              phonenumber: event.phoneNumber,
            );
            await login(authenticatedUserDetails);
          }

          emit(state.copyWith(otpVerified: true));
        } catch (e) {
          ThemeToast.errorToast(e.toString());
          emit(state.copyWith(failedOTPVerification: true));
          return;
        }
      } else if (event is ResendOTP) {
        emit(state.copyWith(sendOTPLoading: true));
        await authRepository.resentOtp(phonenumber: event.phoneNumber);
        emit(state.copyWith(otpResent: true));
      }
    });
  }

  // trigger the login event
  Future<void> login(AuthenticatedUserDetails authenticatedUserDetails) async {
    try {
      if (authenticatedUserDetails.credentialAvailable) {
        authenticationBloc.add(LoggedIn(
          accessToken: authenticatedUserDetails.accessToken!,
        ));
      } else {
        throw ("User credential not available, unable to login");
      }
    } catch (e) {
      rethrow;
    }
  }
}

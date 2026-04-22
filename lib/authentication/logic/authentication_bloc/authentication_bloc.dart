import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:willcartfood/authentication/auth_shared_preference/authentication_token_shared_pref.dart';
import 'package:willcartfood/authentication/repository/auth_repository.dart';
import 'package:willcartfood/utility/tools/shared_preference_manager.dart';
import 'package:willcartfood/widgets/theme_toaste.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthRepository authRepository;

  AuthenticationBloc({
    required this.authRepository,
  }) : super(AuthenticationUninitialized()) {
    final authenticationTokenSharedPref = AuthenticationTokenSharedPref();
    on<AuthenticationEvent>(
      (event, emit) async {
        if (event is AppStarted) {
          emit(AuthenticationLoading());
          if (await authenticationTokenSharedPref.hasToken()) {
            emit(const AuthenticationAuthenticated());
          } else {
            emit(const AuthenticationUnauthenticated());
          }
          return;
        } else if (event is LogIN) {
          emit(LogInS());
        } else if (event is SignIN) {
          emit(SignUpS());
        } else if (event is LoggedIn) {
          emit(AuthenticationLoading());

          //StoreToken
          await _storeToken(
            accessToken: event.accessToken,
          );
          emit(const AuthenticationAuthenticated());
          return;
        } else if (event is LoggedOut) {
          try {
            emit(AuthenticationLoading());
            final prefs = await SharedPreferences.getInstance();
            await prefs.remove('clarity_user_set');

            //logout from server
            await authRepository.logout();

            //logout if any firebase session is going on
            //await firebaseLoginRepository.logout();
            //Clear the locale cache to remove all the saved objects like cached network image etc
            await DefaultCacheManager().emptyCache();

            if (isClosed) {
              return;
            }
            emit(const AuthenticationUnauthenticated());
          } catch (e) {
            //if the logout api failed, then emit the Authenticated state
            emit(const AuthenticationAuthenticated());
            await ThemeToast.errorToast(e.toString());
            return;
          }
        }
      },
    );
  }
}

///Store accessToken on the device local cache
Future<void> _storeToken({
  required String accessToken,
}) async {
  await AuthenticationTokenSharedPref().storeCreds(
    key: SharedPreferenceKeys.accessToken,
    token: accessToken,
  );
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'authentication_bloc.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

class AppStarted extends AuthenticationEvent {}

class LogIN extends AuthenticationEvent {}
class SignIN extends AuthenticationEvent {}


class LoggedIn extends AuthenticationEvent {
  final String accessToken;
  const LoggedIn({
    required this.accessToken,
  });
  @override
  List<Object> get props => [accessToken];
}



class LoggedOut extends AuthenticationEvent {
  const LoggedOut();
  @override
  List<Object> get props => [];
}

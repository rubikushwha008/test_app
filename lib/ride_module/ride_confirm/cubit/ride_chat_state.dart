part of 'ride_chat_cubit.dart';

class RideChatState {
  //  extends Equatable
  const RideChatState();

  // @override
  // List<Object> get props => [];
}

final class RideChatInitial extends RideChatState {}

class RideChatSuccess extends RideChatState {
  List<RideChatModel> messagesList;
  String rideStatus;
  RideChatSuccess({required this.messagesList, required this.rideStatus});
}

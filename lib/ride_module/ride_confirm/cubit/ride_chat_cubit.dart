import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

import '../../../main_home/my_orders/screens/pick_drop/repository/my_orders_pick_and_drop_repository.dart';

import '../model/ride_chat_model.dart';

part 'ride_chat_state.dart';

class RideChatCubit extends Cubit<RideChatState> {
  RideChatCubit() : super(RideChatInitial());
  CollectionReference messages =
      FirebaseFirestore.instance.collection("driverChat");
  List<RideChatModel> messagesList = [];

  void sendMessage({
    required String message,
    required String rideId,
    required String toUserId,
    required String loggedInUserId,
    required String type,
    // required String toName,
    // required String fromName,
    // required String toImage,
    // required String fromImage,
  }) async {
    var docId = rideId;
    if (!await checkIfDocExists(docId)) {
      print('No document found with the given rideId.');
    }
    try {
      final initialMessage = {
        'message': message,
        'to_userId': toUserId,
        'from_userId': loggedInUserId,
        // 'to_name': toName,
        // 'from_name': fromName,
        // 'to_image': toImage,
        // 'from_image': fromImage,
        'ride_id': rideId,
        'created_at': DateTime.now(),
        'conversation_id': docId,
        'message_type': 'message',
        '${loggedInUserId}_count': 0,
        'last_message_time': FieldValue.serverTimestamp(),
      };
      messages.doc(docId).set({
        'message': message,
        'to_userId': toUserId,
        'from_userId': loggedInUserId,
        // 'to_name': toName,
        // 'from_name': fromName,
        // 'to_image': toImage,
        // 'from_image': fromImage,
        'created_at': DateTime.now(),
        'conversation_id': docId,
        'ride_id': rideId,
        'message_type': 'message',
        '${loggedInUserId}_count': 0,
        'last_message_time': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)); // Ensure document exists or is created

      messages.doc(docId).collection('message').add(initialMessage);
      await PickAndDropMyOrdersRepository()
          .sendChatNoti(rideId: rideId, message: message, type: type);
    } catch (e) {
      print("errro $e");
    }
  }

  Future<bool> checkIfDocExists(String docId) async {
    try {
      var collectionRef = FirebaseFirestore.instance.collection('driverChat');

      var doc = await collectionRef.doc(docId).get();
      return doc.exists;
    } catch (e) {
      print("firebase error $e");
      rethrow;
    }
  }

  void getMessages(rideId) async {
    print('get ride $rideId');

    messages
        .doc(rideId)
        .collection('message')
        .orderBy('created_at', descending: true)
        .snapshots()
        .listen((event) async {
      messagesList =
          event.docs.map((doc) => RideChatModel.fromJson(doc.data()!)).toList();
      final rideDetailsResponseModel = await PickAndDropMyOrdersRepository()
          .featchPickDropRideDetails(rideId: rideId, type: 'cab');
      print('get ms ${rideDetailsResponseModel!.rideDetailsDataModel.status}');
      print('get ms ${rideDetailsResponseModel!.rideDetailsDataModel.id}');

      emit(RideChatSuccess(
          messagesList: messagesList,
          rideStatus: rideDetailsResponseModel.rideDetailsDataModel.status));
    });
  }
}

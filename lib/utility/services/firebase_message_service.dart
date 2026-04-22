import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FirebaseMessageService {
  FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

  Future<String> generateFirebaseMessageToken() async {
    print('HELLOOOOOO');
    try {
      final deviceToken = await firebaseMessaging.getToken();
      if (deviceToken != null) {
        return deviceToken;
      } else {
        throw ("Unable to register device");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      rethrow;
    }
  }

  Future<void> deleteFirebaseMessageToken() async {
    try {
      await firebaseMessaging.deleteToken();
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}

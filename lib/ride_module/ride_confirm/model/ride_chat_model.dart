import 'package:cloud_firestore/cloud_firestore.dart';

class RideChatModel {
  final String message;
  final String toUserId;
  final String fromUserId;
  // final String toName;
  // final String fromName;
  // final String toImage;
  // final String fromImage;
  final String rideId;
  final Timestamp createdAt;

  RideChatModel(
      {required this.message,
      required this.toUserId,
      required this.fromUserId,
      // required this.toName,
      // required this.fromName,
      // required this.toImage,
      // required this.fromImage,
      required this.rideId,
      required this.createdAt});

  factory RideChatModel.fromJson(Map<String, dynamic> jsonData) {
    return RideChatModel(
        message: jsonData['message'] ?? '',
        toUserId: jsonData['to_userId'] ?? '',
        fromUserId: jsonData['from_userId'] ?? '',
        // toName: jsonData['to_name'] ?? '',
        // fromName: jsonData['from_name'] ?? '',
        // toImage: jsonData['to_image'] ?? '',
        // fromImage: jsonData['from_image'] ?? '',
        rideId: jsonData['ride_id'] ?? '',
        createdAt: jsonData['created_at'] ?? '');
  }
}

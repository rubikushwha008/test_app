class CheckRideStatueResponse {
  final String errCode;
  final String message;

  CheckRideStatueResponse({
    required this.errCode,
    required this.message,
  });

  factory CheckRideStatueResponse.fromJson(Map<String, dynamic> json) {
    return CheckRideStatueResponse(
      errCode: json['err_code'],
      message: json['message'],
    );
  }
}

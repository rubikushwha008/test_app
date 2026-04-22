class FileUploadModel {
  final String errorCode;
  final String message;
  final String title;
  final String? error; // Make 'error' nullable

  FileUploadModel({
    required this.errorCode,
    required this.message,
    required this.title,
    this.error, // Make 'error' nullable in the constructor
  });

  factory FileUploadModel.fromJson(Map<String, dynamic> json) {
    return FileUploadModel(
      errorCode: json['err_code'] ?? "",
      message: json['message'] ?? "",
      title: json['title'] ?? "",
      error:
          json['error'], // 'error' can be null or present based on 'errorCode'
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'err_code': errorCode,
      'message': message,
      'title': title,
      if (errorCode == 'invalid')
        'error': error, // Include 'error' only when errorCode is 'invalid'
    };
  }
}

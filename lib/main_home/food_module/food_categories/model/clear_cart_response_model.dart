import 'dart:convert';

ClearCartResponse clearCartResponseFromJson(String str) =>
    ClearCartResponse.fromJson(json.decode(str));

String clearCartResponseToJson(ClearCartResponse data) =>
    json.encode(data.toJson());

class ClearCartResponse {
  String errCode;
  String title;
  String message;
  Data data;

  ClearCartResponse({
    required this.errCode,
    required this.title,
    required this.message,
    required this.data,
  });

  factory ClearCartResponse.fromJson(Map<String, dynamic> json) =>
      ClearCartResponse(
        errCode: json["err_code"],
        title: json["title"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "title": title,
        "message": message,
        "data": data.toJson(),
      };
}

class Data {
  String message;

  Data({
    required this.message,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
      };
}

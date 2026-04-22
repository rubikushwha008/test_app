import 'dart:convert';

VersionControlModel versionControlModelFromJson(String str) =>
    VersionControlModel.fromJson(json.decode(str));

String versionControlModelToJson(VersionControlModel data) =>
    json.encode(data.toJson());

class VersionControlModel {
  String errCode;
  String forceUpdate;
  String message;
  String userAndroidAppLink;
  String userIosAppLink;

  VersionControlModel({
    required this.errCode,
    required this.forceUpdate,
    required this.message,
    required this.userAndroidAppLink,
    required this.userIosAppLink,
  });

  factory VersionControlModel.fromJson(Map<String, dynamic> json) =>
      VersionControlModel(
        errCode: json["err_code"],
        message: json["message"],
        forceUpdate: json['force_update'] ?? 'no',
        userAndroidAppLink: json["user_android_app_link"],
        userIosAppLink: json["user_ios_app_link"],
      );

  Map<String, dynamic> toJson() => {
        "err_code": errCode,
        'force_update': forceUpdate,
        "message": message,
        "user_android_app_link": userAndroidAppLink,
        "user_ios_app_link": userIosAppLink,
      };
}

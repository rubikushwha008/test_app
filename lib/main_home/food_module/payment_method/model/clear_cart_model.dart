class ClearCartModel {
  String? errCode;
  String? title;
  String? message;
  ClearCartData? data;

  ClearCartModel({this.errCode, this.title, this.message, this.data});

  ClearCartModel.fromJson(Map<String, dynamic> json) {
    errCode = json['err_code'];
    title = json['title'];
    message = json['message'];
    data =
        json['data'] != null ? new ClearCartData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['err_code'] = this.errCode;
    data['title'] = this.title;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ClearCartData {
  String? message;

  ClearCartData({this.message});

  ClearCartData.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}

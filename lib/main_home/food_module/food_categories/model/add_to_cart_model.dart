class AddToCartModel {
  AddToCartModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.sessCartId,
    required this.tempCartItemsId,
  });
  late final dynamic errCode;
  late final dynamic title;
  late final dynamic message;
  late final dynamic sessCartId;
  late final dynamic tempCartItemsId;

  AddToCartModel.fromJson(Map<dynamic, dynamic> json) {
    errCode = json['err_code'];
    title = json['title'];
    message = json['message'];
    sessCartId = json['sess_cart_id'];
    tempCartItemsId = json['temp_cart_items_id'];
  }

  Map<dynamic, dynamic> toJson() {
    final _data = <dynamic, dynamic>{};
    _data['err_code'] = errCode;
    _data['title'] = title;
    _data['message'] = message;
    _data['sess_cart_id'] = sessCartId;
    _data['temp_cart_items_id'] = tempCartItemsId;
    return _data;
  }
}

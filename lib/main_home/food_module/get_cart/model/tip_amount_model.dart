class TipAmountModel {
  TipAmountModel({
    required this.errCode,
    required this.header,
    required this.description,
    required this.image,
    required this.data,
  });
  late final String errCode;
  late final String header;
  late final String description;
  late final String image;
  late final List<Data> data;

  TipAmountModel.fromJson(Map<String, dynamic> json) {
    errCode = json['err_code'] ?? '';
    header = json['header'] ?? '';
    description = json['description'] ?? '';
    image = json['image'] ?? "";
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['err_code'] = errCode;
    _data['header'] = header;
    _data['description'] = description;
    _data['image'] = image;
    _data['data'] = data.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Data {
  Data(
      {required this.tipAmount,
      required this.emoji,
      required this.title,
      required this.amount});
  late final String tipAmount;
  late final String emoji;
  late final String title;
  late final String amount;

  Data.fromJson(Map<String, dynamic> json) {
    tipAmount = json['tip_amount'] ?? "";
    emoji = json['emoji'] ?? "";
    title = json['title'] ?? "";
    amount = json['amount'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['tip_amount'] = tipAmount;
    _data['emoji'] = emoji;
    _data['title'] = title;
    _data['amount'] = amount;
    return _data;
  }
}

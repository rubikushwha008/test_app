class WalletTransationsNewDataModel {
   final String id;
  final String customersId;
  final String type;
  final String amount;
  final String comment;
  final String createdAt;

  WalletTransationsNewDataModel({
    required this.id,
    required this.customersId,
    required this.type,
    required this.amount,
    required this.comment,
    required this.createdAt,
  });

  factory WalletTransationsNewDataModel.fromJson(Map<String, dynamic> json) {
    return WalletTransationsNewDataModel(
       id: json['id'] ,
      customersId: json['customers_id'] ?? 'NA',
      type: json['type'] ?? 'NA',
      amount: json['amount'] ?? 'NA',
      comment: json['comment'] ?? 'NA',
      createdAt: json['created_at'] ?? 'NA',
    );
  }
}

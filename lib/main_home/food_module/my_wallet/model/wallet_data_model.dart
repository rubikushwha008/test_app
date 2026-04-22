import 'package:willcartfood/main_home/food_module/my_wallet/model/wallet_transations_model.dart';

class WalletDataResponseModel {
  final List<WalletTransationsNewDataModel> data;
  final String walletAmount;

  WalletDataResponseModel({
    required this.data,
    required this.walletAmount,
  });

  factory WalletDataResponseModel.fromJson(Map<String, dynamic> json) {
    return WalletDataResponseModel(
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => WalletTransationsNewDataModel.fromJson(e))
          .toList(),
      walletAmount: json['wallet_amount'] ?? '0',
    );
  }
}

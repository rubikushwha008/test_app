class GoodsDataResponseModel {
  final List<GoodsDataItemModel> goodsDataItemModel;

  GoodsDataResponseModel({
    required this.goodsDataItemModel,
  });

  factory GoodsDataResponseModel.fromJson(Map<String, dynamic> json) {
    return GoodsDataResponseModel(
      goodsDataItemModel: (json['data'] as List<dynamic>? ?? [])
          .map((e) => GoodsDataItemModel.fromJson(e))
          .toList(),
    );
  }
}

class GoodsDataItemModel {
  final String id;
  final String title;

  GoodsDataItemModel({
    required this.id,
    required this.title,
  });

  factory GoodsDataItemModel.fromJson(Map<String, dynamic> json) {
    return GoodsDataItemModel(
      id: json['id'],
      title: json['title'] ?? 'Others',
    );
  }
}

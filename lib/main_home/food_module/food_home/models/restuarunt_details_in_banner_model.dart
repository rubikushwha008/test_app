class RestaurentDetailsModel {
  final String id;
  final String? refCode;
  final String? seoUrl;
  final String? restaurantName;

  RestaurentDetailsModel({
    required this.id,
    this.refCode,
    this.seoUrl,
    this.restaurantName,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'ref_code': refCode,
      'seo_url': seoUrl,
      'restaurant_name': restaurantName,
    };
  }

  factory RestaurentDetailsModel.fromMap(Map<String, dynamic> map) {
    return RestaurentDetailsModel(
      id: map['id'],
      refCode: map['ref_code'],
      seoUrl: map['seo_url'],
      restaurantName: map['restaurant_name'],
    );
  }
}

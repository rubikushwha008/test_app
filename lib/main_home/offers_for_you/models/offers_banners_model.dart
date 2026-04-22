class OfferBannersDataNewDataModel {
  final String id;
  final String image;
  final String createdAt;
  final String updatedAt;
  final String displayOrder;
  final String status;
  final String citiesId;
  final String restaurantsId;
  final String seoUrl;

  OfferBannersDataNewDataModel(
      {required this.id,
      required this.image,
      required this.createdAt,
      required this.updatedAt,
      required this.displayOrder,
      required this.status,
      required this.citiesId,
      required this.restaurantsId,
      required this.seoUrl});

  factory OfferBannersDataNewDataModel.fromJson(Map<String, dynamic> json) {
    return OfferBannersDataNewDataModel(
        id: json["id"],
        image: json["image"] ?? 'N/A',
        createdAt: json["createdAt"] ?? 'N/A',
        updatedAt: json["updatedAt"] ?? 'N/A',
        displayOrder: json["displayOrder"] ?? 'N/A',
        status: json["status"] ?? 'N/A',
        citiesId: json["citiesId"] ?? 'N/A',
        restaurantsId: json["restaurantsId"] ?? 'N/A',
        seoUrl: json['seo_url'] ?? '');
  }
}

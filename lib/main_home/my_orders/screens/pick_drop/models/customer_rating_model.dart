class CustomerRating {
  String review;
  String rating;
  String customerName;
  String image;

  CustomerRating({
    required this.review,
    required this.rating,
    required this.customerName,
    required this.image,
  });

  factory CustomerRating.fromJson(Map<String, dynamic> json) => CustomerRating(
        review: json["review"] ?? "",
        rating: json["rating"] ?? "",
        customerName: json["customer_name"] ?? "",
        image: json["image"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "review": review,
        "rating": rating,
        "customer_name": customerName,
        "image": image,
      };
}

List<OnboardingModel> onboardingModelFromMap(Map<String, dynamic> json) =>
    List.from(json['data'].map((e) => OnboardingModel.fromMap(e)));

class OnboardingModel {
  OnboardingModel({
    required this.id,
    required this.image,
    required this.title,
    required this.description,
  });
  final String id;
  final String image;
  final String title;
  final String description;

  factory OnboardingModel.fromMap(Map<String, dynamic> json) => OnboardingModel(
      id: json['id'],
      image: json["image"],
      title: json["title"],
      description: json["description"]);
}

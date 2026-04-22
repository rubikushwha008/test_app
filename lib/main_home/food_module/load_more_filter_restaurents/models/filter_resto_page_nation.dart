class FilerRestoPaginationModel {
  FilerRestoPaginationModel({
    required this.currentPage,
    required this.lastPage,
  });

  int currentPage;
  final int lastPage;

  bool get isLastPage => currentPage == lastPage;

  factory FilerRestoPaginationModel.initial() =>
      FilerRestoPaginationModel(currentPage: 0, lastPage: 0);

  factory FilerRestoPaginationModel.fromMap(Map<String, dynamic> json) => FilerRestoPaginationModel(
      currentPage: json["current_page"] ?? 1,
      lastPage: json["total_pages"] ?? 1);

  //  totalResultsFound: json["total_results_found"],
  // totalPages: json["total_pages"],
}

class PaginationSearchRestoModel {
  PaginationSearchRestoModel({
    required this.currentPage,
    required this.lastPage,
  });

  int currentPage;
  final int lastPage;

  bool get isLastPage => currentPage == lastPage;

  factory PaginationSearchRestoModel.initial() =>
      PaginationSearchRestoModel(currentPage: 0, lastPage: 0);

  factory PaginationSearchRestoModel.fromMap(Map<String, dynamic> json) => PaginationSearchRestoModel(
      currentPage: json["current_page"] ?? 1,
      lastPage: json["total_pages"] ?? 1);
}

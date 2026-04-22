class PaginationSearchDishModel {
  PaginationSearchDishModel({
    required this.currentPage,
    required this.lastPage,
  });

  int currentPage;
  final int lastPage;

  bool get isLastPage => currentPage == lastPage;

  factory PaginationSearchDishModel.initial() =>
      PaginationSearchDishModel(currentPage: 0, lastPage: 0);

  factory PaginationSearchDishModel.fromMap(Map<String, dynamic> json) =>
      PaginationSearchDishModel(
          currentPage: json["current_page"] ?? 1,
          lastPage: json["total_pages"] ?? 1);
}

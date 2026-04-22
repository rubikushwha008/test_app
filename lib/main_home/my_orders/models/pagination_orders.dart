class PaginationModelOrders {
  PaginationModelOrders({
    required this.currentPage,
    required this.lastPage,
  });

  int currentPage;

  final int lastPage;

  bool get isLastPage => currentPage == lastPage;

  factory PaginationModelOrders.initial() =>
      PaginationModelOrders(currentPage: 0, lastPage: 0);

  factory PaginationModelOrders.fromMap(Map<String, dynamic> json) {
    print("API Response: $json");
    return PaginationModelOrders(
        currentPage: json["current_page"] ?? 1,
        lastPage: json["total_pages"] ?? 1);
  }
}

// resto_list_models_fixed.dart
import 'resto_list_model.dart';

class PaginationModel {
  int currentPage;
  final int lastPage;

  PaginationModel({
    required this.currentPage,
    required this.lastPage,
  });

  bool get isLastPage => currentPage == lastPage;

  factory PaginationModel.fromMap(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: json["current_page"] ?? 1,
      lastPage: json["total_pages"] ?? 1,
    );
  }

  PaginationModel copyWith({
    int? currentPage,
    int? lastPage,
  }) {
    return PaginationModel(
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
    );
  }
}

class RestResponseModel {
  final List<RestoDataModel> results;
  final PaginationModel paginationModel;

  RestResponseModel({
    required this.results,
    required this.paginationModel,
  });

  RestResponseModel copyWith({
    List<RestoDataModel>? results,
    PaginationModel? paginationModel,
  }) {
    return RestResponseModel(
      results: results ?? this.results,
      paginationModel: paginationModel ?? this.paginationModel,
    );
  }

  /// FIXED: Accepts List<RestoDataModel> (NOT a RestResponseModel)
  RestResponseModel paginationCopyWith({
    required List<RestoDataModel> newData,
  }) {
    return RestResponseModel(
      results: [
        ...results,
        ...newData, // THIS IS VALID NOW
      ],
      paginationModel: paginationModel.copyWith(
        currentPage: paginationModel.currentPage + 1,
      ),
    );
  }
}

// To parse this JSON data, do
//
//     final myRewardsModel = myRewardsModelFromJson(jsonString);

import 'dart:convert';

MyRewardsModel myRewardsModelFromJson(String str) => MyRewardsModel.fromJson(json.decode(str));

String myRewardsModelToJson(MyRewardsModel data) => json.encode(data.toJson());

class MyRewardsModel {
    String errCode;
    String wallet;
    String minValue;
    String maxValue;
    String title;
    String message;
    Data data;
    Pagination pagination;

    MyRewardsModel({
        required this.errCode,
        required this.wallet,
        required this.minValue,
        required this.maxValue,
        required this.title,
        required this.message,
        required this.data,
        required this.pagination,
    });

    factory MyRewardsModel.fromJson(Map<String, dynamic> json) => MyRewardsModel(
        errCode: json["err_code"],
        wallet: json["wallet"],
        minValue: json["min_value"],
        maxValue: json["max_value"],
        title: json["title"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
        pagination: Pagination.fromJson(json["pagination"]),
    );

    Map<String, dynamic> toJson() => {
        "err_code": errCode,
        "wallet": wallet,
        "min_value": minValue,
        "max_value": maxValue,
        "title": title,
        "message": message,
        "data": data.toJson(),
        "pagination": pagination.toJson(),
    };
}

class Data {
    int totalResultsFound;
    int totalPages;
    List<Result> results;

    Data({
        required this.totalResultsFound,
        required this.totalPages,
        required this.results,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        totalResultsFound: json["total_results_found"],
        totalPages: json["total_pages"],
        results: List<Result>.from(json["results"].map((x) => Result.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "total_results_found": totalResultsFound,
        "total_pages": totalPages,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
    };
}

class Result {
    String id;
    String customersId;
    String refId;
    String amount;
    String createdDate;
    String transactionId;
    String type;

    Result({
        required this.id,
        required this.customersId,
        required this.refId,
        required this.amount,
        required this.createdDate,
        required this.transactionId,
        required this.type,
    });

    factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        customersId: json["customers_id"],
        refId: json["ref_id"],
        amount: json["amount"],
        createdDate: json["created_date"],
        transactionId: json["transaction_id"],
        type: json["type"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "customers_id": customersId,
        "ref_id": refId,
        "amount": amount,
        "created_date": createdDate,
        "transaction_id": transactionId,
        "type": type,
    };
}

class Pagination {
    int page;
    String pagination;
    PaginationHelper paginationHelper;

    Pagination({
        required this.page,
        required this.pagination,
        required this.paginationHelper,
    });

    factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        page: json["page"],
        pagination: json["pagination"],
        paginationHelper: PaginationHelper.fromJson(json["pagination_helper"]),
    );

    Map<String, dynamic> toJson() => {
        "page": page,
        "pagination": pagination,
        "pagination_helper": paginationHelper.toJson(),
    };
}

class PaginationHelper {
    int perPage;
    int curPage;

    PaginationHelper({
        required this.perPage,
        required this.curPage,
    });

    factory PaginationHelper.fromJson(Map<String, dynamic> json) => PaginationHelper(
        perPage: json["per_page"],
        curPage: json["cur_page"],
    );

    Map<String, dynamic> toJson() => {
        "per_page": perPage,
        "cur_page": curPage,
    };
}

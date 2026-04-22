import 'dart:convert';
/// err_code : "valid"
/// title : "Catering Requests"
/// message : "Total Requests 16"
/// data : {"total_results_found":16,"total_pages":2,"results":[{"id":"18","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"17","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"16","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"15","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"14","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"13","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"12","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"11","customers_id":"91","restaurants_id":"0","name":"Raju ","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"10","customers_id":"91","restaurants_id":"0","name":"","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"9","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"}]}
/// pagination : {"page":0,"pagination":"<ul class=\"pagination\"><li class=\"active\"><a>1</a></li><li><a href=\"https://colormoon.in/Trimmit_food/dashboard?&page=2\" data-ci-pagination-page=\"2\">2</a></li><li><a href=\"https://colormoon.in/Trimmit_food/dashboard?&page=2\" data-ci-pagination-page=\"2\" rel=\"next\">&gt;</a></li></ul>","pagination_helper":{"per_page":10,"cur_page":1}}

MyCteringRequest myCteringRequestFromJson(String str) => MyCteringRequest.fromJson(json.decode(str));
String myCteringRequestToJson(MyCteringRequest data) => json.encode(data.toJson());
class MyCteringRequest {
  MyCteringRequest({
      String? errCode, 
      String? title, 
      String? message, 
      Data? data, 
      Pagination? pagination,}){
    _errCode = errCode;
    _title = title;
    _message = message;
    _data = data;
    _pagination = pagination;
}

  MyCteringRequest.fromJson(dynamic json) {
    _errCode = json['err_code'];
    _title = json['title'];
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  String? _errCode;
  String? _title;
  String? _message;
  Data? _data;
  Pagination? _pagination;
MyCteringRequest copyWith({  String? errCode,
  String? title,
  String? message,
  Data? data,
  Pagination? pagination,
}) => MyCteringRequest(  errCode: errCode ?? _errCode,
  title: title ?? _title,
  message: message ?? _message,
  data: data ?? _data,
  pagination: pagination ?? _pagination,
);
  String? get errCode => _errCode;
  String? get title => _title;
  String? get message => _message;
  Data? get data => _data;
  Pagination? get pagination => _pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['err_code'] = _errCode;
    map['title'] = _title;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    if (_pagination != null) {
      map['pagination'] = _pagination?.toJson();
    }
    return map;
  }

}

/// page : 0
/// pagination : "<ul class=\"pagination\"><li class=\"active\"><a>1</a></li><li><a href=\"https://colormoon.in/Trimmit_food/dashboard?&page=2\" data-ci-pagination-page=\"2\">2</a></li><li><a href=\"https://colormoon.in/Trimmit_food/dashboard?&page=2\" data-ci-pagination-page=\"2\" rel=\"next\">&gt;</a></li></ul>"
/// pagination_helper : {"per_page":10,"cur_page":1}

Pagination paginationFromJson(String str) => Pagination.fromJson(json.decode(str));
String paginationToJson(Pagination data) => json.encode(data.toJson());
class Pagination {
  Pagination({
      num? page, 
      String? pagination, 
      PaginationHelper? paginationHelper,}){
    _page = page;
    _pagination = pagination;
    _paginationHelper = paginationHelper;
}

  Pagination.fromJson(dynamic json) {
    _page = json['page'];
    _pagination = json['pagination'];
    _paginationHelper = json['pagination_helper'] != null ? PaginationHelper.fromJson(json['pagination_helper']) : null;
  }
  num? _page;
  String? _pagination;
  PaginationHelper? _paginationHelper;
Pagination copyWith({  num? page,
  String? pagination,
  PaginationHelper? paginationHelper,
}) => Pagination(  page: page ?? _page,
  pagination: pagination ?? _pagination,
  paginationHelper: paginationHelper ?? _paginationHelper,
);
  num? get page => _page;
  String? get pagination => _pagination;
  PaginationHelper? get paginationHelper => _paginationHelper;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = _page;
    map['pagination'] = _pagination;
    if (_paginationHelper != null) {
      map['pagination_helper'] = _paginationHelper?.toJson();
    }
    return map;
  }

}

/// per_page : 10
/// cur_page : 1

PaginationHelper paginationHelperFromJson(String str) => PaginationHelper.fromJson(json.decode(str));
String paginationHelperToJson(PaginationHelper data) => json.encode(data.toJson());
class PaginationHelper {
  PaginationHelper({
      num? perPage, 
      num? curPage,}){
    _perPage = perPage;
    _curPage = curPage;
}

  PaginationHelper.fromJson(dynamic json) {
    _perPage = json['per_page'];
    _curPage = json['cur_page'];
  }
  num? _perPage;
  num? _curPage;
PaginationHelper copyWith({  num? perPage,
  num? curPage,
}) => PaginationHelper(  perPage: perPage ?? _perPage,
  curPage: curPage ?? _curPage,
);
  num? get perPage => _perPage;
  num? get curPage => _curPage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['per_page'] = _perPage;
    map['cur_page'] = _curPage;
    return map;
  }

}

/// total_results_found : 16
/// total_pages : 2
/// results : [{"id":"18","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"17","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"16","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"15","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"14","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"13","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"12","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"11","customers_id":"91","restaurants_id":"0","name":"Raju ","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"10","customers_id":"91","restaurants_id":"0","name":"","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"},{"id":"9","customers_id":"91","restaurants_id":"0","name":"Raju","mobile":"2147483647","address":"New COlony","type":"Birthday Function","no_of_packs":"170","pincode":"533002","instructions":"PLease follow some packages"}]

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      num? totalResultsFound, 
      num? totalPages, 
      List<Results>? results,}){
    _totalResultsFound = totalResultsFound;
    _totalPages = totalPages;
    _results = results;
}

  Data.fromJson(dynamic json) {
    _totalResultsFound = json['total_results_found'];
    _totalPages = json['total_pages'];
    if (json['results'] != null) {
      _results = [];
      json['results'].forEach((v) {
        _results?.add(Results.fromJson(v));
      });
    }
  }
  num? _totalResultsFound;
  num? _totalPages;
  List<Results>? _results;
Data copyWith({  num? totalResultsFound,
  num? totalPages,
  List<Results>? results,
}) => Data(  totalResultsFound: totalResultsFound ?? _totalResultsFound,
  totalPages: totalPages ?? _totalPages,
  results: results ?? _results,
);
  num? get totalResultsFound => _totalResultsFound;
  num? get totalPages => _totalPages;
  List<Results>? get results => _results;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_results_found'] = _totalResultsFound;
    map['total_pages'] = _totalPages;
    if (_results != null) {
      map['results'] = _results?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : "18"
/// customers_id : "91"
/// restaurants_id : "0"
/// name : "Raju"
/// mobile : "2147483647"
/// address : "New COlony"
/// type : "Birthday Function"
/// no_of_packs : "170"
/// pincode : "533002"
/// instructions : "PLease follow some packages"

Results resultsFromJson(String str) => Results.fromJson(json.decode(str));
String resultsToJson(Results data) => json.encode(data.toJson());
class Results {
  Results({
      String? id, 
      String? customersId, 
      String? restaurantsId, 
      String? name, 
      String? mobile, 
      String? address, 
      String? type, 
      String? noOfPacks, 
      String? pincode, 
      String? instructions,}){
    _id = id;
    _customersId = customersId;
    _restaurantsId = restaurantsId;
    _name = name;
    _mobile = mobile;
    _address = address;
    _type = type;
    _noOfPacks = noOfPacks;
    _pincode = pincode;
    _instructions = instructions;
}

  Results.fromJson(dynamic json) {
    _id = json['id'];
    _customersId = json['customers_id'];
    _restaurantsId = json['restaurants_id'];
    _name = json['name'];
    _mobile = json['mobile'];
    _address = json['address'];
    _type = json['type'];
    _noOfPacks = json['no_of_packs'];
    _pincode = json['pincode'];
    _instructions = json['instructions'];
  }
  String? _id;
  String? _customersId;
  String? _restaurantsId;
  String? _name;
  String? _mobile;
  String? _address;
  String? _type;
  String? _noOfPacks;
  String? _pincode;
  String? _instructions;
Results copyWith({  String? id,
  String? customersId,
  String? restaurantsId,
  String? name,
  String? mobile,
  String? address,
  String? type,
  String? noOfPacks,
  String? pincode,
  String? instructions,
}) => Results(  id: id ?? _id,
  customersId: customersId ?? _customersId,
  restaurantsId: restaurantsId ?? _restaurantsId,
  name: name ?? _name,
  mobile: mobile ?? _mobile,
  address: address ?? _address,
  type: type ?? _type,
  noOfPacks: noOfPacks ?? _noOfPacks,
  pincode: pincode ?? _pincode,
  instructions: instructions ?? _instructions,
);
  String? get id => _id;
  String? get customersId => _customersId;
  String? get restaurantsId => _restaurantsId;
  String? get name => _name;
  String? get mobile => _mobile;
  String? get address => _address;
  String? get type => _type;
  String? get noOfPacks => _noOfPacks;
  String? get pincode => _pincode;
  String? get instructions => _instructions;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['customers_id'] = _customersId;
    map['restaurants_id'] = _restaurantsId;
    map['name'] = _name;
    map['mobile'] = _mobile;
    map['address'] = _address;
    map['type'] = _type;
    map['no_of_packs'] = _noOfPacks;
    map['pincode'] = _pincode;
    map['instructions'] = _instructions;
    return map;
  }

}
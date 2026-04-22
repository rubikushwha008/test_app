class JobPostsModel {
  JobPostsModel({
    required this.errCode,
    required this.title,
    required this.message,
    required this.data,
    required this.pagination,
  });
  late final String errCode;
  late final String title;
  late final String message;
  late final Data data;
  late final Pagination pagination;

  JobPostsModel.fromJson(Map<String, dynamic> json){
    errCode = json['err_code'];
    title = json['title'];
    message = json['message'];
    data = Data.fromJson(json['data']);
    pagination = Pagination.fromJson(json['pagination']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['err_code'] = errCode;
    _data['title'] = title;
    _data['message'] = message;
    _data['data'] = data.toJson();
    _data['pagination'] = pagination.toJson();
    return _data;
  }
}

class Data {
  Data({
    required this.totalResultsFound,
    required this.totalPages,
    required this.results,
  });
  late final int totalResultsFound;
  late final int totalPages;
  late final List<Results> results;

  Data.fromJson(Map<String, dynamic> json){
    totalResultsFound = json['total_results_found'];
    totalPages = json['total_pages'];
    results = List.from(json['results']).map((e)=>Results.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['total_results_found'] = totalResultsFound;
    _data['total_pages'] = totalPages;
    _data['results'] = results.map((e)=>e.toJson()).toList();
    return _data;
  }
}

class Results {
  Results({
    required this.id,
    required this.restaurantsId,
    required this.title,
    required this.location,
    required this.exp,
    required this.salary,
    required this.vacancy,
    required this.skills,
    required this.description,
    required this.status,
  });
  late final String id;
  late final String restaurantsId;
  late final String title;
  late final String location;
  late final String exp;
  late final String salary;
  late final String vacancy;
  late final String skills;
  late final String description;
  late final String status;

  Results.fromJson(Map<String, dynamic> json){
    id = json['id'];
    restaurantsId = json['restaurants_id'];
    title = json['title'];
    location = json['location'];
    exp = json['exp'];
    salary = json['salary'];
    vacancy = json['vacancy'];
    skills = json['skills'];
    description = json['description'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['restaurants_id'] = restaurantsId;
    _data['title'] = title;
    _data['location'] = location;
    _data['exp'] = exp;
    _data['salary'] = salary;
    _data['vacancy'] = vacancy;
    _data['skills'] = skills;
    _data['description'] = description;
    _data['status'] = status;
    return _data;
  }
}

class Pagination {
  Pagination({
    required this.page,
    required this.pagination,
    required this.paginationHelper,
  });
  late final String page;
  late final String pagination;
  late final PaginationHelper paginationHelper;

  Pagination.fromJson(Map<String, dynamic> json){
    page = json['page'];
    pagination = json['pagination'];
    paginationHelper = PaginationHelper.fromJson(json['pagination_helper']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['page'] = page;
    _data['pagination'] = pagination;
    _data['pagination_helper'] = paginationHelper.toJson();
    return _data;
  }
}

class PaginationHelper {
  PaginationHelper({
    required this.perPage,
    required this.curPage,
  });
  late final int perPage;
  late final int curPage;

  PaginationHelper.fromJson(Map<String, dynamic> json){
    perPage = json['per_page'];
    curPage = json['cur_page'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['per_page'] = perPage;
    _data['cur_page'] = curPage;
    return _data;
  }
}
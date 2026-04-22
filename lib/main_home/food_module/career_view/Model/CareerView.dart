class CareerView {
  CareerView({
    required this.errCode,
    required this.title,
    required this.data,
  });
  late final dynamic errCode;
  late final dynamic title;
  late final Data data;

  CareerView.fromJson(Map<dynamic, dynamic> json){
    errCode = json['err_code'];
    title = json['title'];
    data = Data.fromJson(json['data']);
  }

  Map<dynamic, dynamic> toJson() {
    final _data = <dynamic, dynamic>{};
    _data['err_code'] = errCode;
    _data['title'] = title;
    _data['data'] = data.toJson();
    return _data;
  }
}

class Data {
  Data({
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
  late final dynamic id;
  late final dynamic restaurantsId;
  late final dynamic title;
  late final dynamic location;
  late final dynamic exp;
  late final dynamic salary;
  late final dynamic vacancy;
  late final dynamic skills;
  late final dynamic description;
  late final dynamic status;

  Data.fromJson(Map<dynamic, dynamic> json){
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

  Map<dynamic, dynamic> toJson() {
    final _data = <dynamic, dynamic>{};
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
// ignore_for_file: file_names

class AboutRestaurantModel {
  dynamic errCode;
  dynamic title;
  dynamic message;
  Data? data;

  AboutRestaurantModel({this.errCode, this.title, this.message, this.data});

  AboutRestaurantModel.fromJson(Map<dynamic, dynamic> json) {
    errCode = json['err_code'];
    title = json['title'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
    data['err_code'] = errCode;
    data['title'] = title;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  dynamic description;
  dynamic displayAddress;
  dynamic latitude;
  dynamic longitude;
  List<BusinessHours>? businessHours;

  Data(
      {this.description,
      this.displayAddress,
      this.latitude,
      this.longitude,
      this.businessHours});

  Data.fromJson(Map<dynamic, dynamic> json) {
    description = json['description'];
    displayAddress = json['display_address'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    if (json['business_hours'] != null) {
      businessHours = <BusinessHours>[];
      json['business_hours'].forEach((v) {
        businessHours!.add(new BusinessHours.fromJson(v));
      });
    }
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
    data['description'] = description;
    data['display_address'] = displayAddress;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    if (businessHours != null) {
      data['business_hours'] = businessHours!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BusinessHours {
  dynamic displayWeekName;
  dynamic displayTimings;

  BusinessHours({this.displayWeekName, this.displayTimings});

  BusinessHours.fromJson(Map<dynamic, dynamic> json) {
    displayWeekName = json['display_week_name'];
    displayTimings = json['display_timings'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
    data['display_week_name'] = displayWeekName;
    data['display_timings'] = displayTimings;
    return data;
  }
}

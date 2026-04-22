class AddressList {
  String? errCode;
  String? title;
  String? message;
  List<Data>? data;

  AddressList({this.errCode, this.title, this.message, this.data});

  AddressList.fromJson(Map<String, dynamic> json) {
    errCode = json['err_code'];
    title = json['title'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['err_code'] = this.errCode;
    data['title'] = this.title;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? id;
  String? customerName;
  String? customersId;
  String? addressType;
  String? addressTypeText;
  String? addressDescription;
  String? address;
  String? doorNo;
  String? landmark;
  String? latitude;
  String? longitude;
  String? contactNumber;
  String? createdAt;
  String? updatedAt;
  String? status;

  Data(
      {this.id,
      this.customersId,
      this.customerName,
      this.addressType,
      this.addressTypeText,
      this.addressDescription,
      this.address,
      this.doorNo,
      this.landmark,
      this.latitude,
      this.longitude,
      this.contactNumber,
      this.createdAt,
      this.updatedAt,
      this.status});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    customerName = json['customer_name'];
    customersId = json['customers_id'];
    addressType = json['address_type'];
    addressTypeText = json['address_type_text'];
    addressDescription = json['address_description'];
    address = json['address'];
    doorNo = json['door_no'];
    landmark = json['landmark'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    contactNumber = json['contact_number'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['customer_name'] = this.customerName;
    data['customers_id'] = this.customersId;
    data['address_type'] = this.addressType;
    data['address_type_text'] = this.addressTypeText;
    data['address_description'] = this.addressDescription;
    data['address'] = this.address;
    data['door_no'] = this.doorNo;
    data['landmark'] = this.landmark;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['contact_number'] = this.contactNumber;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['status'] = this.status;
    return data;
  }
}

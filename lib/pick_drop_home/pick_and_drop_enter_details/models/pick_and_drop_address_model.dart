class PickAndDropAddressListModel {
  final List<PickUpAddressModel> pickUpAddressModel;

  PickAndDropAddressListModel({
    required this.pickUpAddressModel,
  });

  factory PickAndDropAddressListModel.fromJson(Map<String, dynamic> json) {
    return PickAndDropAddressListModel(
      pickUpAddressModel: (json['data'] as List<dynamic>? ?? [])
          .map((e) => PickUpAddressModel.fromJson(e))
          .toList(),
    );
  }
}

class PickUpAddressModel {
  final String id;
  final String customersId;
  final String addressType;
  final String addressDescription;
  final String address;
  final String latitude;
  final String longitude;
  final String customerName;
  final String contactNumber;
  final String customerNumber;

  PickUpAddressModel({
    required this.id,
    required this.customersId,
    required this.addressType,
    required this.addressDescription,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.customerName,
    required this.contactNumber,
    required this.customerNumber,
  });

  factory PickUpAddressModel.fromJson(Map<String, dynamic> json) {
    return PickUpAddressModel(
      id: json['id'] ?? '',
      customersId: json['customers_id'] ?? '',
      addressType: json['address_type'] ?? '',
      addressDescription: json['address_description'] ?? '',
      address: json['address'] ?? '',
      latitude: json['latitude'] ?? '',
      longitude: json['longitude'] ?? '',
      customerName: json['customer_name'] ?? '',
      contactNumber: json['contact_number'] ?? '',
      customerNumber: json['customer_mobile'] ?? '',
    );
  }
}

 
            // "id": "91",
            // "customers_id": "10",
            // "address_type": "Other",
            // "address_description": "Hello House",
            // "address": "kailasapuram,santhi nagar,lakshmi narayana puram",
            // "latitude": "17.2356",
            // "longitude": "84.6356",
            // "customer_name": "Satish Tester",
            // "contact_number": "9876543210",
            // "customer_mobile": "9876543210"
      


    
   

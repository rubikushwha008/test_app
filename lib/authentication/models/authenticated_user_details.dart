class AuthenticatedUserDetails {
  final String? id;
  final String? customerName;
  final String? email;
  final String? accessToken;
  final String phoneNumber;

  AuthenticatedUserDetails({
    required this.id,
    required this.customerName,
    required this.email,
    required this.accessToken,
    required this.phoneNumber,
  });

  bool get credentialAvailable => accessToken != null;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id':id,
      'customer_name': customerName,
      'email': email,
      'access_token': accessToken,
      'mobile': phoneNumber,
    };
  }

  factory AuthenticatedUserDetails.fromMap(Map<String, dynamic> map) {
    return AuthenticatedUserDetails(
      id: map['id'],
      customerName:map['customer_name'],
      email: map['email'],
      accessToken: map['access_token'],
      phoneNumber: map['mobile'],
    );
  }
}

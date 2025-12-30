class GetProfileDate {
  bool success;
  int statusCode;
  String message;
  Data? data;

  GetProfileDate({
    required this.success,
    required this.statusCode,
    required this.message,
     this.data,
  });

  factory GetProfileDate.fromJson(Map<String, dynamic> json) {
    return GetProfileDate(
      success: json['success'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  String id;
  String firstName;
  String lastName;
  String email;
  String role;
  dynamic lavel;
  String userName;
  DateTime createdAt;
  DateTime updatedAt;

  Data({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.lavel,
    required this.userName,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      role: json['role'],
      lavel: json['lavel'],
      userName: json['userName'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

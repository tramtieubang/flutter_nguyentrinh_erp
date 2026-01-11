class ProfileModel {
  final int id;
  final String username;
  final String name;
  //final String role;
  final String email;
  final String phone;
  final int staffCode;

  final String department;
  final String position;
  final String businessField;

  ProfileModel({
    required this.id,
    required this.username,
    required this.name,
    //required this.role,
    required this.email,
    required this.phone,
    required this.staffCode,

    required this.department,
    required this.position,
    required this.businessField,

  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      username: json['username'],
      name: json['name'],//
      //role: json['role'],
      email: json['email'],
      phone: json['phone'],
      staffCode: json['id'],

      department: json['department'] ?? '',
      position: json['position'] ?? '',
      businessField: json['business_field'] ?? '',
    );
  }

  /// ✅ CẦN CÁI NÀY ĐỂ LƯU LOCAL
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'name': name,
      'email': email,
      'phone': phone,
      'staffCode': staffCode,
      'department': department,
      'position': position,
      'business_field': businessField,
    };
  }

}

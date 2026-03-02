class UserModel {
  int? id;
  String? username;
  String fullName;
  String email;
  String? country;
  String? password;
  String? confirmPassword;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? gender;
  String? imageUrl;

  UserModel({
    this.id,
    this.username,
    required this.fullName,
    required this.email,
    this.country,
    this.password,
    this.confirmPassword,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.gender,
    this.imageUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'],
      fullName: '${json['first_name'] ?? ''} ${json['last_name'] ?? ''}'.trim(),
      email: json['email'] ?? '',
      firstName: json['first_name'],
      lastName: json['last_name'],
    );
  }
}

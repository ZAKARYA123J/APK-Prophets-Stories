class UserModel {
  String fullName;
  String email;
  String country;
  String password;
  String confirmPassword;
  String? phoneNumber;
  String? gender;
  String? imageUrl;

  static const List<String> genders = ['Homme', 'Femme', 'Autre'];

  UserModel({
    required this.fullName,
    required this.email,
    required this.country,
    required this.password,
    required this.confirmPassword,
    this.phoneNumber,
    this.gender,
    this.imageUrl,
  });
}

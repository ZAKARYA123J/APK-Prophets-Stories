class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String country;
  final String? phoneNumber;
  final String? gender;
  final String? imageUrl;

  UserModel({
    this.id = '',
    this.fullName = '',
    this.email = '',
    this.country = '',
    this.phoneNumber,
    this.gender,
    this.imageUrl,
  });
}

class User {
  String name;
  String email;
  String country;
  String password;
  String confirmPassword;

  User({
    required this.name,
    required this.email,
    required this.country,
    required this.password,
    required this.confirmPassword,
  });

  // Pour convertir en JSON (envoi à l'API)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'country': country,
      'password': password,
      'confirmPassword': confirmPassword,
    };
  }
  // Pour convertir depuis JSON (API)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      email: json['email'],
      country: json['country'],
      password: json['password'],
      confirmPassword: json['confirmPassword'],
    );
  }


}

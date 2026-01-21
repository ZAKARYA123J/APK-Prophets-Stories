import 'dart:io';

class User {
  String name;
  String email;
  String country;
  String password;
  String confirmPassword;
  String? gender; 
  File? image; 
  int coins; 
  int aiCoins;
  int badges; 
  int storiesRead; 
  int dayStreak; 
  String totalTime;

  User({
    required this.name,
    required this.email,
    required this.country,
    required this.password,
    required this.confirmPassword,
    this.gender,
    this.image, 
    this.coins = 0, 
    this.aiCoins = 0, 
    this.badges = 0, 
    this.storiesRead = 0, 
    this.dayStreak = 0, 
    this.totalTime = "0h 0m",
  });

  // Pour convertir en JSON (envoi à l'API)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'country': country,
      'password': password,
      'confirmPassword': confirmPassword,
      'gender': gender, 
      'coins': coins, 
      'aiCoins': aiCoins, 
      'badges': badges, 
      'storiesRead': storiesRead, 
      'dayStreak': dayStreak, 
      'totalTime': totalTime,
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
      gender: json['gender'], 
      coins: json['coins'] ?? 0, 
      aiCoins: json['aiCoins'] ?? 0, 
      badges: json['badges'] ?? 0, 
      storiesRead: json['storiesRead'] ?? 0, 
      dayStreak: json['dayStreak'] ?? 0, 
      totalTime: json['totalTime'] ?? "0h 0m",

    );
  }


}

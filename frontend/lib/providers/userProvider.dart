import 'package:flutter/material.dart';
import 'package:histoires_prophetes/models/GamificationModel.dart';
import 'package:histoires_prophetes/models/KidsStatsModel.dart';
import 'package:histoires_prophetes/models/ProfileModel.dart';
import 'package:histoires_prophetes/models/QuizStatsModel.dart';
import 'package:histoires_prophetes/models/ReadingProgressModel.dart';
import 'package:histoires_prophetes/models/UserModel.dart';

class UserStore extends ChangeNotifier {
  UserModel? user;
  ProfileModel profile = ProfileModel();
  ReadingProgressModel readingProgress = ReadingProgressModel();
  QuizStatsModel quizStats = QuizStatsModel();
  GamificationModel gamification = GamificationModel();
  KidsStatsModel kidsStats = KidsStatsModel();

  void setUser(UserModel? newUser) {
    user = newUser;
    notifyListeners();
  }
}

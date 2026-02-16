class ProfileModel {
  final int totalCoins;
  final int aiCoins;
  final int totalTime;
  final int dayStreak;
  final int storiesRead;
  final int level;
  final List<String> badges;
  final List<String> favoriteChapters;

    ProfileModel({
    this.totalCoins = 0,
    this.aiCoins = 0,
    this.totalTime = 0,
    this.dayStreak = 0,
    this.storiesRead = 0,
    this.level = 1,
    List<String>? badges,
    List<String>? favoriteChapters,
  })  : badges = badges ?? [],
        favoriteChapters = favoriteChapters ?? [];

}

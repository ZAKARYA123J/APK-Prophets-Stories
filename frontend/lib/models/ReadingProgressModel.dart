class ReadingProgressModel {
  final double progressPercentage;
  final int chaptersCompleted;
  final int versesRead;
  final int readingTime;
  final int longestStreak;
  final int currentStreak;

  ReadingProgressModel({
    this.progressPercentage = 0.0,
    this.chaptersCompleted = 0,
    this.versesRead = 0,
    this.readingTime = 0,
    this.longestStreak = 0,
    this.currentStreak = 0,
  });
}

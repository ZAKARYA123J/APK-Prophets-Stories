class StoryModel {
  final int? id;
  final String title;
  final String content;
  final String language;
  final int prophetId;
  final DateTime? createdAt;

  StoryModel({
    this.id,
    required this.title,
    required this.content,
    required this.language,
    required this.prophetId,
    this.createdAt,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      id: json['id'],
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      language: json['language'] ?? 'en',
      prophetId: json['prophet_id'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'content': content,
      'language': language,
      'prophet_id': prophetId,
    };
  }
}

class ProphetModel {
  final int? id; 
  final String nameAr;
  final String nameFr;
  final String nameEn;
  final String shortDescription;
  final String biography;
  final int? order;
  final bool isValidated;
  final DateTime? createdAt;

  ProphetModel({
    this.id,
    required this.nameAr,
    required this.nameFr,
    required this.nameEn,
    this.shortDescription = '',
    this.biography = '',
    this.order,
    this.isValidated = false,
    this.createdAt,
  });

  factory ProphetModel.fromJson(Map<String, dynamic> json) {
    return ProphetModel(
      id: json['id'],
      nameAr: json['name_ar'] ?? '',
      nameFr: json['name_fr'] ?? '',
      nameEn: json['name_en'] ?? '',
      shortDescription: json['short_description'] ?? '',
      biography: json['biography'] ?? '',
      order: json['order'],
      isValidated: json['is_validated'] ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name_ar': nameAr,
      'name_fr': nameFr,
      'name_en': nameEn,
      'short_description': shortDescription,
      'biography': biography,
      'order': order,
      'is_validated': isValidated,
    };
  }
}

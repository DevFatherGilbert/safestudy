class TutorBook {
  final String id;
  final String tutorId;
  final String title;
  final String description;
  final double price;
  final String? coverImageUrl;
  final String? fileUrl;
  final double rating;
  final int totalRatings;
  final int downloads;
  final int reads;
  final String category;
  final DateTime createdAt;

  TutorBook({
    required this.id,
    required this.tutorId,
    required this.title,
    required this.description,
    required this.price,
    this.coverImageUrl,
    this.fileUrl,
    required this.rating,
    required this.totalRatings,
    required this.downloads,
    required this.reads,
    required this.category,
    required this.createdAt,
  });

  factory TutorBook.fromJson(Map<String, dynamic> json) {
    return TutorBook(
      id: json['id']?.toString() ?? '',
      tutorId: json['tutor_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      price: _parseDouble(json['price']),
      coverImageUrl: _parseNullableString(json['cover_image_url']),
      fileUrl: _parseNullableString(json['file_url']),
      rating: _parseDouble(json['rating']),
      totalRatings: _parseInt(json['total_ratings']),
      downloads: _parseInt(json['downloads']),
      reads: _parseInt(json['reads']),
      category: json['category']?.toString() ?? 'General',
      createdAt: _parseDate(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tutor_id': tutorId,
      'title': title,
      'description': description,
      'price': price,
      'cover_image_url': coverImageUrl,
      'file_url': fileUrl,
      'rating': rating,
      'total_ratings': totalRatings,
      'downloads': downloads,
      'reads': reads,
      'category': category,
      'created_at': createdAt.toIso8601String(),
    };
  }

  static double _parseDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value.trim()) ?? 0.0;
    }
    return 0.0;
  }

  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      return int.tryParse(value.trim()) ?? 0;
    }
    return 0;
  }

  static String? _parseNullableString(dynamic value) {
    if (value == null) return null;
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }

  static DateTime _parseDate(dynamic value) {
    if (value is DateTime) return value;
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }
    return DateTime.now();
  }
}

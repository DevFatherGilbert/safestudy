class MarketplaceBook {
  final String id;
  final String title;
  final String description;
  final double price;
  double rating;
  int totalRatings;
  final int downloads;
  final int reads;
  final String coverUrl;
  final String fileUrl;
  final String category;
  final DateTime createdAt;
  bool isPurchased;
  bool isReadAllowed;
  int? userRating;

  MarketplaceBook({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.totalRatings,
    required this.downloads,
    required this.reads,
    required this.coverUrl,
    required this.fileUrl,
    required this.category,
    required this.createdAt,
    this.isPurchased = false,
    this.isReadAllowed = false,
    this.userRating,
  });

  factory MarketplaceBook.fromMap(Map<String, dynamic> map) {
    return MarketplaceBook(
      id: map['id']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      price: double.tryParse(map['price']?.toString() ?? '0') ?? 0,
      rating: double.tryParse(map['rating']?.toString() ?? '0') ?? 0,
      totalRatings: int.tryParse(map['total_ratings']?.toString() ?? '0') ?? 0,
      downloads: int.tryParse(map['downloads']?.toString() ?? '0') ?? 0,
      reads: int.tryParse(map['reads']?.toString() ?? '0') ?? 0,
      coverUrl: map['cover_image_url']?.toString() ?? map['cover_url']?.toString() ?? 'https://ui-avatars.com/api/?name=Book&background=random',
      fileUrl: map['file_url']?.toString() ?? '',
      category: map['category']?.toString() ?? 'General',
      createdAt: DateTime.tryParse(map['created_at']?.toString() ?? '') ?? DateTime.now(),
    );
  }
}

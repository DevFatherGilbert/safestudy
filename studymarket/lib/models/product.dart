class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String imageUrl;
  final String sellerName;
  final bool isVerified;
  final String condition;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    required this.sellerName,
    required this.isVerified,
    required this.condition,
  });

  // Sample data
  static List<Product> sampleProducts = [
    Product(
      id: '1',
      title: 'Introduction to Algorithms',
      description: 'Comprehensive textbook on algorithms and data structures.',
      price: 45.00,
      category: 'Books',
      imageUrl: 'https://via.placeholder.com/200',
      sellerName: 'John Doe',
      isVerified: true,
      condition: 'Good',
    ),
    Product(
      id: '2',
      title: 'Computer Networks Notes',
      description: 'Detailed notes on OSI model and TCP/IP.',
      price: 15.00,
      category: 'Notes',
      imageUrl: 'https://via.placeholder.com/200',
      sellerName: 'Jane Smith',
      isVerified: true,
      condition: 'New',
    ),
    // Add more sample products as needed
  ];
}

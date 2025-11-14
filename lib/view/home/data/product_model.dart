class ProductModel {
  final int id;
  final String title;
  final String description;
  final int price;
  final double rating;
  final int stock;
  final String brand;
  final String category;
  final double discountPercentage;
  final String thumbnail;
  final List<String> images;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.category,
    required this.discountPercentage,
    required this.thumbnail,
    required this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      // تصحيح: التحويل إلى int بضمان عدم وجود double
      id: (json['id'] as num?)?.toInt() ?? 0,
      // تصحيح: التعامل مع null عبر ?? ''
      title: (json['title'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      // تصحيح: التحويل إلى int بضمان عدم وجود double
      price: (json['price'] as num?)?.toInt() ?? 0,
      // تصحيح: التحويل إلى double بضمان عدم وجود null
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      // تصحيح: التحويل إلى int بضمان عدم وجود double
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      brand: (json['brand'] as String?) ?? '',
      category: (json['category'] as String?) ?? '',
      discountPercentage:
          (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      thumbnail: (json['thumbnail'] as String?) ?? '',
      // التعامل مع القائمة الفارغة
      images: List<String>.from((json['images'] as List<dynamic>?) ?? []),
    );
  }

  toJson() {}
}

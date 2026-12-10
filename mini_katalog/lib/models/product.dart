// Ürün model sınıfı - JSON verisini Dart nesnesine çevirmek için kullanıyoruz
// Derste öğrendiğimiz fromJson / toJson mantığı burada uygulandı

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final String color;
  // opsiyonel alanlar - detay sayfasında göstermek için
  final String? size;
  final String? weight;

  // Constructor
  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.color = 'Space Gray',
    this.size,
    this.weight,
  });

  // JSON'dan Product nesnesine çevirme (fromJson)
  // API'den veri geldiğinde bu metodu kullanacağız
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String,
      color: json['color'] as String? ?? 'Space Gray',
      size: json['size'] as String?,
      weight: json['weight'] as String?,
    );
  }

  // Product nesnesini JSON'a çevirme (toJson)
  // Veriyi kaydetmek veya göndermek için lazım olabilir
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
      'color': color,
      'size': size,
      'weight': weight,
    };
  }
}

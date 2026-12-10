// Ürün model sınıfı
// Bu sınıf ile JSON verisini Dart nesnesine dönüştürüyoruz
// Derste öğrendiğimiz fromJson ve toJson mantığını uyguladım

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  // kahveye özel alanlar
  final String origin; // menşei (Kolombiya, Etiyopya vs)
  final String intensity; // yoğunluk seviyesi
  final String volume; // boyut (ml, gr)

  // Constructor
  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.origin = '',
    this.intensity = '',
    this.volume = '',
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
      origin: json['origin'] as String? ?? '',
      intensity: json['intensity'] as String? ?? '',
      volume: json['volume'] as String? ?? '',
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
      'origin': origin,
      'intensity': intensity,
      'volume': volume,
    };
  }
}

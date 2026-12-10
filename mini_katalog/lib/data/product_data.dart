// Ürün verileri - JSON simülasyonu
// Normalde bu veriler API'den gelecek ama biz eğitim amaçlı
// burada sabit (hardcoded) olarak tanımlıyoruz
// Derste öğrendiğimiz JSON yapısını simüle ediyoruz

import '../models/product.dart';

class ProductData {
  // JSON formatında ürün verileri (simülasyon)
  // Gerçek projede bu veriler API'den gelir
  static final List<Map<String, dynamic>> _jsonData = [
    {
      'id': 1,
      'name': 'AirPods Pro (2nd Gen)',
      'description':
          'AirPods Pro 2. nesil, aktif gürültü engelleme özelliği ile çevredeki sesleri azaltır. '
              'Şeffaf mod ile çevrenizi duyabilirsiniz. MagSafe şarj kutusu ile birlikte gelir. '
              'Kişiselleştirilmiş uzamsal ses deneyimi sunar.',
      'price': 249.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=AirPods+Pro',
      'category': 'Audio',
      'color': 'White',
      'size': 'Compact',
      'weight': '5.3 g',
    },
    {
      'id': 2,
      'name': 'AirPods Max',
      'description':
          'Apple tasarımlı dinamik sürücü ile yüksek kaliteli ses. '
              'Aktif gürültü engelleme ve şeffaf mod. '
              'Digital Crown ile kolay kontrol. Paslanmaz çelik çerçeve ve nefes alan örgü başlık.',
      'price': 549.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=AirPods+Max',
      'category': 'Audio',
      'color': 'Space Gray',
      'size': 'Over-Ear',
      'weight': '384.8 g',
    },
    {
      'id': 3,
      'name': 'HomePod',
      'description':
          'Oda dolduran ses deneyimi sunan akıllı hoparlör. '
              'Siri desteği ile sesli komutlarla müzik çalabilir, akıllı ev cihazlarınızı kontrol edebilirsiniz. '
              'Çoklu oda ses sistemi oluşturabilirsiniz.',
      'price': 299.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=HomePod',
      'category': 'Speaker',
      'color': 'Midnight',
      'size': '6.6 inches',
      'weight': '2.3 kg',
    },
    {
      'id': 4,
      'name': 'HomePod Mini',
      'description':
          'Küçük boyutuna rağmen etkileyici ses kalitesi sunan akıllı hoparlör. '
              'Siri ile uyumlu, akıllı ev kontrolü yapabilirsiniz. '
              'Intercom özelliği ile ev içi iletişim kurabilirsiniz.',
      'price': 99.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=HomePod+Mini',
      'category': 'Speaker',
      'color': 'Orange',
      'size': '3.3 inches',
      'weight': '345 g',
    },
    {
      'id': 5,
      'name': 'iPhone 15 Pro',
      'description':
          'A17 Pro çip ile en güçlü iPhone. Titanyum tasarım, '
              'Action Button ve USB-C bağlantısı. 48MP ana kamera ile profesyonel fotoğraflar. '
              'ProMotion ekran teknolojisi ile akıcı deneyim.',
      'price': 999.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=iPhone+15+Pro',
      'category': 'Phone',
      'color': 'Natural Titanium',
      'size': '6.1 inches',
      'weight': '187 g',
    },
    {
      'id': 6,
      'name': 'MacBook Pro 14"',
      'description':
          'M3 Pro veya M3 Max çip ile profesyonel performans. '
              '14.2 inç Liquid Retina XDR ekran. 18 saate kadar pil ömrü. '
              'Profesyonel iş akışları için tasarlandı.',
      'price': 1599.0,
      'imageUrl':
          'https://via.placeholder.com/300x300.png?text=MacBook+Pro+14',
      'category': 'Laptop',
      'color': 'Space Black',
      'size': '14.2 inches',
      'weight': '1.6 kg',
    },
    {
      'id': 7,
      'name': 'iPad Air',
      'description':
          'M1 çip ile güçlü performans. 10.9 inç Liquid Retina ekran. '
              'Apple Pencil ve Magic Keyboard desteği. '
              'Touch ID ile güvenli kilit açma. Wi-Fi 6 desteği.',
      'price': 599.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=iPad+Air',
      'category': 'Tablet',
      'color': 'Blue',
      'size': '10.9 inches',
      'weight': '461 g',
    },
    {
      'id': 8,
      'name': 'Apple Watch Ultra',
      'description':
          'En dayanıklı ve yetenekli Apple Watch. Titanyum kasa, '
              '49mm ekran, 36 saate kadar pil ömrü. '
              'Dalış, yürüyüş ve koşu için gelişmiş özellikler. Action Button.',
      'price': 799.0,
      'imageUrl':
          'https://via.placeholder.com/300x300.png?text=Apple+Watch+Ultra',
      'category': 'Watch',
      'color': 'Titanium',
      'size': '49mm',
      'weight': '61.3 g',
    },
  ];

  // JSON verisinden Product listesi oluşturma
  // fromJson metodunu kullanarak her bir Map'i Product nesnesine çeviriyoruz
  static List<Product> getProducts() {
    return _jsonData.map((json) => Product.fromJson(json)).toList();
  }

  // Kategorileri çekme - filtreleme için kullanacağız
  static List<String> getCategories() {
    // Set kullanarak tekrar eden kategorileri engelliyoruz
    Set<String> categories = {};
    for (var json in _jsonData) {
      categories.add(json['category'] as String);
    }
    return categories.toList();
  }
}

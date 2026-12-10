// Ürün verileri - JSON simülasyonu
// Normalde bu veriler API'den gelecek ama biz eğitim amaçlı
// burada sabit (hardcoded) olarak tanımlıyoruz
// Kahve dükkanı konsepti ile ürünler oluşturduk

import '../models/product.dart';

class ProductData {
  // JSON formatında ürün verileri (simülasyon)
  // Gerçek projede bu veriler API'den gelir
  static final List<Map<String, dynamic>> _jsonData = [
    {
      'id': 1,
      'name': 'Klasik Türk Kahvesi',
      'description':
          'Geleneksel yöntemle pişirilen Türk kahvesi. '
              'İnce çekilmiş kahve çekirdekleri ile cezve\'de köpüklü olarak hazırlanır. '
              'Yanında bir bardak su ve lokum ile servis edilir.',
      'price': 45.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Turk+Kahvesi',
      'category': 'Sicak Kahve',
      'origin': 'Brezilya Harmanı',
      'intensity': 'Orta',
      'volume': '80 ml',
    },
    {
      'id': 2,
      'name': 'Espresso',
      'description':
          'Yüksek basınç altında hazırlanan yoğun ve aromatik İtalyan kahvesi. '
              'Kremalı üst tabakası ile servis edilir. '
              'Enerjik bir başlangıç için ideal tercih.',
      'price': 55.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Espresso',
      'category': 'Sicak Kahve',
      'origin': 'Kolombiya',
      'intensity': 'Yüksek',
      'volume': '30 ml',
    },
    {
      'id': 3,
      'name': 'Cappuccino',
      'description':
          'Espresso üzerine buharla ısıtılmış süt ve süt köpüğü eklenerek hazırlanır. '
              'Üzerine tarçın veya kakao serpilerek servis edilebilir. '
              'Kahve ve süt dengesini sevenler için ideal.',
      'price': 70.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Cappuccino',
      'category': 'Sicak Kahve',
      'origin': 'Etiyopya',
      'intensity': 'Orta',
      'volume': '200 ml',
    },
    {
      'id': 4,
      'name': 'Caramel Latte',
      'description':
          'Espresso, sıcak süt ve karamel şurubu ile hazırlanan tatlı kahve. '
              'Üzerine karamel sos ve süt köpüğü ile süslenir. '
              'Tatlı sevenler için harika bir seçenek.',
      'price': 85.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Caramel+Latte',
      'category': 'Sicak Kahve',
      'origin': 'Guatemala',
      'intensity': 'Düşük',
      'volume': '350 ml',
    },
    {
      'id': 5,
      'name': 'Ice Americano',
      'description':
          'Çift shot espresso üzerine soğuk su ve buz eklenerek hazırlanır. '
              'Sıcak yaz günlerinde ferahlatıcı bir kahve deneyimi sunar. '
              'Şekersiz olarak servis edilir, isteğe göre tatlandırılabilir.',
      'price': 65.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Ice+Americano',
      'category': 'Soguk Kahve',
      'origin': 'Kolombiya',
      'intensity': 'Orta-Yüksek',
      'volume': '400 ml',
    },
    {
      'id': 6,
      'name': 'Mocha Frappuccino',
      'description':
          'Espresso, süt, çikolata sosu ve buz ile blender\'da karıştırılarak hazırlanır. '
              'Üzerine krem şanti ve çikolata sosu ile süslenir. '
              'Yaz aylarının vazgeçilmez içeceği.',
      'price': 90.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Mocha+Frappe',
      'category': 'Soguk Kahve',
      'origin': 'Brezilya',
      'intensity': 'Düşük',
      'volume': '450 ml',
    },
    {
      'id': 7,
      'name': 'Matcha Latte',
      'description':
          'Japonya\'dan özel ithal matcha tozu ile hazırlanan yeşil çay latte. '
              'Sıcak süt ile karıştırılarak kremamsı bir doku elde edilir. '
              'Antioksidan bakımından zengin ve enerji verici.',
      'price': 80.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Matcha+Latte',
      'category': 'Cay',
      'origin': 'Japonya',
      'intensity': 'Hafif',
      'volume': '300 ml',
    },
    {
      'id': 8,
      'name': 'Tiramisu Cheesecake',
      'description':
          'Kahveli parmak bisküvi tabanı üzerine mascarpone krem peyniri ile hazırlanır. '
              'Üzerine kakao tozu serpilir. '
              'Kahvenizin yanında mükemmel bir eşlikçi.',
      'price': 110.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Tiramisu',
      'category': 'Tatli',
      'origin': 'İtalya',
      'intensity': '-',
      'volume': '1 Dilim',
    },
    {
      'id': 9,
      'name': 'Cold Brew',
      'description':
          '12-24 saat boyunca soğuk suda demlenen özel filtre kahve. '
              'Düşük asitli ve yumuşak içimli bir kahve deneyimi sunar. '
              'Buz ile servis edilir, süt eklenebilir.',
      'price': 75.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Cold+Brew',
      'category': 'Soguk Kahve',
      'origin': 'Etiyopya',
      'intensity': 'Orta',
      'volume': '400 ml',
    },
    {
      'id': 10,
      'name': 'Brownie',
      'description':
          'Bol çikolatalı, içi yumuşak ve nemli brownie. '
              'Ceviz parçaları ile zenginleştirilmiştir. '
              'Sıcak olarak servis edilir, üzerine dondurma eklenebilir.',
      'price': 75.0,
      'imageUrl': 'https://via.placeholder.com/300x300.png?text=Brownie',
      'category': 'Tatli',
      'origin': '-',
      'intensity': '-',
      'volume': '1 Porsiyon',
    },
  ];

  // JSON verisinden Product listesi oluşturma
  // fromJson metodunu kullanarak her bir Map'i Product nesnesine çeviriyoruz
  static List<Product> getProducts() {
    print('Ürünler yükleniyor... toplam: ${_jsonData.length}');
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

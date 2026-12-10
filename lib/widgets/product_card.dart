import 'package:flutter/material.dart';
import '../models/product.dart';
import '../screens/product_detail_screen.dart';

// Ürün kartı widget'ı - GridView içinde gösteriliyor
// Her bir ürün için ayrı bir kart oluşturuluyor
// Stateless widget çünkü kendi state'i yok

class ProductCard extends StatelessWidget {
  final Product product;
  final Function(Product) onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Ürün detay sayfasına git
        // Navigator.push ile sayfa geçişi yapıyoruz
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(
              product: product,
              onAddToCart: onAddToCart,
            ),
          ),
        );
        // debug için yazdırıyoruz
        print('Ürün tıklandı: ${product.name}');
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.brown.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ürün görseli
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F0EB),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Hero(
                  tag: 'product_${product.id}',
                  child: Icon(
                    _getProductIcon(product.name, product.category),
                    size: 50,
                    color: const Color(0xFF6F4E37),
                  ),
                ),
              ),
            ),

            // Ürün bilgileri
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Ürün adı
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Kategori bilgisi
                    Text(
                      product.category,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                    // Fiyat - TL olarak gösteriyoruz
                    Text(
                      '₺${product.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Ürün adına veya kategoriye göre ikon seçme
  // Bazı ürünlere özel ikon atıyoruz, gerisini kategoriye göre
  IconData _getProductIcon(String name, String category) {
    // önce ürüne özel ikonlar
    if (name == 'Klasik Türk Kahvesi') return Icons.coffee; // fincan ikonu
    if (name == 'Tiramisu Cheesecake') return Icons.cake; // pasta ikonu

    // sonra kategoriye göre
    switch (category) {
      case 'Sicak Kahve':
        return Icons.coffee_maker; // sıcak kahve makinesi ikonu
      case 'Soguk Kahve':
        return Icons.ac_unit; // buz/kar tanesi ikonu - soğuk içecek
      case 'Cay':
        return Icons.emoji_food_beverage; // çay bardağı ikonu
      case 'Tatli':
        return Icons.bakery_dining; // pasta/kurabiye ikonu
      default:
        return Icons.local_cafe;
    }
  }
}

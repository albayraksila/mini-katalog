import 'package:flutter/material.dart';
import '../models/product.dart';

// Ürün detay sayfası
// Navigator ile bu sayfaya geçiş yapılıyor
// Route Arguments kullanarak ürün bilgisi taşınıyor

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final Function(Product) onAddToCart;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF3E2723)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Geri',
          style: TextStyle(color: Color(0xFF3E2723), fontSize: 16),
        ),
        titleSpacing: -8,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ürün görseli
            Container(
              width: double.infinity,
              height: 280,
              color: const Color(0xFFF5F0EB),
              child: Center(
                child: Hero(
                  tag: 'product_${product.id}',
                  child: Icon(
                    _getProductIcon(product.name, product.category),
                    size: 100,
                    color: const Color(0xFF6F4E37),
                  ),
                ),
              ),
            ),

            // Ürün bilgileri
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ürün adı
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2723),
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Kategori bilgisi
                  Text(
                    product.category,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Açıklama başlığı
                  const Text(
                    'Açıklama',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2723),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Ürün açıklaması
                  Text(
                    product.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Özellikler
                  const Text(
                    'Detaylar',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2723),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Özellik kartları - kahveye özel bilgiler
                  Row(
                    children: [
                      // Menşei
                      _buildSpecCard(
                        'MENŞE',
                        product.origin.isEmpty ? '-' : product.origin,
                        Icons.public,
                      ),
                      const SizedBox(width: 12),
                      // Yoğunluk
                      _buildSpecCard(
                        'YOĞUNLUK',
                        product.intensity.isEmpty ? '-' : product.intensity,
                        Icons.local_fire_department,
                      ),
                      const SizedBox(width: 12),
                      // Boyut
                      _buildSpecCard(
                        'BOYUT',
                        product.volume.isEmpty ? '-' : product.volume,
                        Icons.local_cafe,
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Fiyat ve Sepete Ekle butonu
                  Row(
                    children: [
                      // Fiyat
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Fiyat',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            '₺${product.price.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF6F4E37),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 24),
                      // Sepete ekle butonu
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            onAddToCart(product);
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6F4E37),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Sepete Ekle',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Özellik kartı widget'ı
  Widget _buildSpecCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F0EB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: const Color(0xFF6F4E37)),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[500],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // Ürün adına veya kategoriye göre ikon seçme
  IconData _getProductIcon(String name, String category) {
    // önce ürüne özel ikonlar
    if (name == 'Klasik Türk Kahvesi') return Icons.coffee; // fincan ikonu
    if (name == 'Tiramisu Cheesecake') return Icons.cake; // pasta ikonu

    // sonra kategoriye göre
    switch (category) {
      case 'Sicak Kahve':
        return Icons.coffee_maker;
      case 'Soguk Kahve':
        return Icons.ac_unit;
      case 'Cay':
        return Icons.emoji_food_beverage;
      case 'Tatli':
        return Icons.bakery_dining;
      default:
        return Icons.local_cafe;
    }
  }
}

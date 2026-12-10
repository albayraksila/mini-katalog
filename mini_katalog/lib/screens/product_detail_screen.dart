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
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Back',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        titleSpacing: -8, // Back yazısını ikon yanına yaklaştır
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ürün görseli
            Container(
              width: double.infinity,
              height: 280,
              color: Colors.grey[100],
              child: Center(
                child: Hero(
                  tag: 'product_${product.id}',
                  child: Image.network(
                    product.imageUrl,
                    height: 200,
                    fit: BoxFit.contain,
                    // Görsel yüklenemezse icon göster
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        _getCategoryIcon(product.category),
                        size: 100,
                        color: Colors.grey[400],
                      );
                    },
                    // Yüklenirken loading göster
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    },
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
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Renk bilgisi
                  Text(
                    product.color,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Açıklama başlığı
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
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

                  // Özellikler (Specifications)
                  const Text(
                    'Specifications',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Özellik kartları
                  Row(
                    children: [
                      // Boyut
                      _buildSpecCard(
                        'SIZE',
                        product.size ?? '-',
                        Icons.straighten,
                      ),
                      const SizedBox(width: 12),
                      // Ağırlık
                      _buildSpecCard(
                        'WEIGHT',
                        product.weight ?? '-',
                        Icons.monitor_weight_outlined,
                      ),
                      const SizedBox(width: 12),
                      // Renk
                      _buildSpecCard(
                        'COLOR',
                        product.color,
                        Icons.palette_outlined,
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
                            'Price',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            '\$${product.price.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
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
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Add to Cart',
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
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: Colors.grey[600]),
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

  // Kategoriye göre ikon seçme - görsel yüklenemezse kullanılıyor
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Audio':
        return Icons.headphones;
      case 'Speaker':
        return Icons.speaker;
      case 'Phone':
        return Icons.phone_iphone;
      case 'Laptop':
        return Icons.laptop_mac;
      case 'Tablet':
        return Icons.tablet_mac;
      case 'Watch':
        return Icons.watch;
      default:
        return Icons.devices;
    }
  }
}

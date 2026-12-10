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
        // MaterialPageRoute kullanarak yeni sayfayı açıyoruz
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(
              product: product,
              onAddToCart: onAddToCart,
            ),
          ),
        );
        // debug için
        print('Ürün tıklandı: ${product.name}');
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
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
                  color: Colors.grey[100],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Hero(
                  tag: 'product_${product.id}',
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Image.network(
                      product.imageUrl,
                      fit: BoxFit.contain,
                      // Görsel yüklenemezse icon göster
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          _getCategoryIcon(product.category),
                          size: 50,
                          color: Colors.grey[400],
                        );
                      },
                    ),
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
                    // Renk bilgisi
                    Text(
                      product.color,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                    // Fiyat
                    Text(
                      '\$${product.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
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

  // Kategoriye göre ikon seçme
  // Görsel yüklenemezse bu ikonlar gösterilir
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

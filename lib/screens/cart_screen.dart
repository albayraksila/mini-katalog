import 'package:flutter/material.dart';
import '../models/product.dart';

// Sepet ekranı - Sepete eklenen ürünler burada gösteriliyor
// Bu ekran basit bir state güncelleme simülasyonu
// Gerçek projede backend/veritabanı kullanılır

class CartScreen extends StatefulWidget {
  final List<Product> cartItems;
  final Function(int) onRemove;

  const CartScreen({
    super.key,
    required this.cartItems,
    required this.onRemove,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    // Toplam fiyatı hesapla
    double totalPrice = 0;
    for (var item in widget.cartItems) {
      totalPrice += item.price;
    }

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
          'Sepetim',
          style: TextStyle(
            color: Color(0xFF3E2723),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: widget.cartItems.isEmpty
          // Sepet boşsa bu ekranı göster
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Sepetin boş',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Menüden ürün ekleyerek başla',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            )
          // Sepette ürün varsa liste göster
          : Column(
              children: [
                // Ürün listesi - ListView.builder kullanıyoruz
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      Product item = widget.cartItems[index];
                      return _buildCartItem(item, index);
                    },
                  ),
                ),

                // Alt bilgi mesajı
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline,
                          size: 16, color: Colors.grey[400]),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Siparişiniz hazırlanma süresine göre 10-15 dk içinde hazır olacaktır.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[400],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // Toplam ve Sipariş Ver butonu
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Toplam fiyat
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Toplam',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            '₺${totalPrice.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF3E2723),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Sipariş butonu (simülasyon)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // Sipariş simülasyonu - dialog göster
                            showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Sipariş Onayı'),
                                content: Text(
                                  'Toplam: ₺${totalPrice.toStringAsFixed(0)}\n'
                                  '${widget.cartItems.length} ürün\n\n'
                                  'Bu bir simülasyondur. Gerçek sipariş verilmez.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx),
                                    child: const Text('Tamam'),
                                  ),
                                ],
                              ),
                            );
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
                            'Sipariş Ver',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  // Sepetteki her bir ürün kartı
  Widget _buildCartItem(Product item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0EB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Ürün görseli
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _getProductIcon(item.name, item.category),
              size: 35,
              color: const Color(0xFF6F4E37),
            ),
          ),
          const SizedBox(width: 12),

          // Ürün bilgileri
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.category,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '₺${item.price.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6F4E37),
                  ),
                ),
              ],
            ),
          ),

          // Silme butonu
          IconButton(
            icon: Icon(Icons.remove_circle_outline, color: Colors.grey[400]),
            onPressed: () {
              setState(() {
                widget.onRemove(index);
              });
              // bilgilendirme
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${item.name} sepetten çıkarıldı'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // Ürün adına veya kategoriye göre ikon seçme
  IconData _getProductIcon(String name, String category) {
    if (name == 'Klasik Türk Kahvesi') return Icons.coffee;
    if (name == 'Tiramisu Cheesecake') return Icons.cake;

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

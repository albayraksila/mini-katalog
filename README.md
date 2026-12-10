# Kahve Dükkanı - Mini Katalog Uygulaması

Flutter eğitim projesi kapsamında geliştirilen bir kahve dükkanı katalog uygulamasıdır.

## Proje Hakkında

Bu uygulama, Flutter ile mobil uygulama geliştirme dersi kapsamında hazırlanan final projesidir. Bir kahve dükkanının menüsünü dijital ortamda sunan basit bir katalog uygulamasıdır. Uygulama; widget yapısı, sayfa geçişleri, temel UI tasarımı, veri modeli oluşturma ve proje klasörleme mantığını uygulamalı olarak göstermektedir.

### Özellikler

- Ürün listeleme (GridView ile kart tabanlı tasarım)
- Ürün detay sayfası (açıklama, menşe, yoğunluk, boyut bilgisi)
- Sepet sistemi (ürün ekleme/çıkarma simülasyonu)
- Ürün arama (isim ve açıklamaya göre filtreleme)
- Kategori filtreleme (Sıcak Kahve, Soğuk Kahve, Çay, Tatlı)
- Sayfa geçişleri (Navigator push/pop)
- JSON veri modeli (fromJson/toJson)
- Hero animasyonu (görsel geçişi)

## Kullanılan Flutter Sürümü

- Flutter SDK: 3.x.x (Stable)
- Dart SDK: 3.x.x

## Kullanılan Teknolojiler

- Flutter (material.dart)
- Dart programlama dili
- Ekstra paket kullanılmamıştır

## Proje Yapısı

```
lib/
├── main.dart                     # Uygulama giriş noktası
├── models/
│   └── product.dart              # Ürün veri modeli (fromJson/toJson)
├── data/
│   └── product_data.dart         # JSON simülasyon verileri
├── screens/
│   ├── home_screen.dart          # Ana sayfa (ürün listesi, arama, filtre)
│   ├── product_detail_screen.dart # Ürün detay sayfası
│   └── cart_screen.dart          # Sepet sayfası
└── widgets/
    └── product_card.dart         # Ürün kartı widget'ı
```

## Çalıştırma Adımları

1. Flutter SDK'nın kurulu olduğundan emin olun:
   ```bash
   flutter doctor
   ```

2. Proje klasörüne gidin:
   ```bash
   cd mini_katalog
   ```

3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```

4. Uygulamayı çalıştırın:
   ```bash
   flutter run
   ```

## Ekran Görüntüleri

### Ana Sayfa
- Kahve ve tatlı ürünleri GridView ile kart şeklinde listelenir
- Üstte arama çubuğu ve kampanya banner'ı bulunur
- Kategori filtreleme butonları mevcuttur (Sıcak Kahve, Soğuk Kahve, Çay, Tatlı)

### Ürün Detay
- Ürün görseli, açıklama ve detaylar (menşe, yoğunluk, boyut)
- Sepete ekleme butonu

### Sepet
- Sepete eklenen ürünler listelenir
- Ürün çıkarma ve toplam fiyat hesaplama
- Sipariş ver butonu (simülasyon)

## Notlar

- Bu proje eğitim amaçlıdır
- Ürün verileri lokal JSON simülasyonu olarak tutulmaktadır
- Sepet sistemi basit bir state güncelleme simülasyonudur (setState)
- Ekstra Flutter paketi kullanılmamıştır (sadece material.dart)
- Fiyatlar TL (₺) cinsinden gösterilmektedir

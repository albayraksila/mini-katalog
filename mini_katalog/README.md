# Mini Katalog Uygulaması

Flutter eğitim projesi kapsamında geliştirilen basit bir ürün katalog uygulamasıdır.

## Proje Hakkında

Bu uygulama, Flutter ile mobil uygulama geliştirme eğitiminin final projesidir. Uygulama; widget yapısı, sayfa geçişleri, temel UI tasarımı, veri modeli oluşturma ve proje klasörleme mantığını uygulamalı olarak göstermektedir.

### Özellikler

- Ürün listeleme (GridView ile kart tabanlı tasarım)
- Ürün detay sayfası (açıklama, özellikler, fiyat)
- Sepet sistemi (ürün ekleme/çıkarma simülasyonu)
- Ürün arama (isim ve açıklamaya göre)
- Kategori filtreleme
- Sayfa geçişleri (Navigator push/pop)
- JSON veri modeli (fromJson/toJson)
- Hero animasyonu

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
│   └── product.dart              # Ürün veri modeli
├── data/
│   └── product_data.dart         # JSON simülasyon verileri
├── screens/
│   ├── home_screen.dart          # Ana sayfa (ürün listesi)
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
- Ürünler GridView ile kart şeklinde listelenir
- Üstte arama çubuğu ve banner bulunur
- Kategori filtreleme butonları mevcuttur

### Ürün Detay
- Ürün görseli, açıklama ve özellikler görüntülenir
- Sepete ekleme butonu bulunur

### Sepet
- Sepete eklenen ürünler listelenir
- Ürün çıkarma ve toplam fiyat hesaplama
- Checkout butonu (simülasyon)

## Notlar

- Bu proje eğitim amaçlıdır
- Ürün verileri lokal JSON simülasyonu olarak tutulmaktadır
- Sepet sistemi basit bir state güncelleme simülasyonudur
- Ekstra Flutter paketi kullanılmamıştır (sadece material.dart)

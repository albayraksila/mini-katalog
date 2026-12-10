import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

// Mini Katalog Uygulaması - Ana giriş noktası
// Flutter eğitim projesi kapsamında geliştirilmiştir
// Bu uygulama basit bir ürün katalog uygulamasıdır

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      // Tema ayarları
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        // AppBar teması
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Scaffold arka plan rengi
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      // Ana sayfa olarak HomeScreen'i açıyoruz
      home: const HomeScreen(),
    );
  }
}

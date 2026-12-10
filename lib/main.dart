import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

// Kahve Dükkanı Katalog Uygulaması - Ana giriş noktası
// Flutter eğitim projesi kapsamında geliştirilmiştir
// Basit bir kahve dükkanı menü ve sipariş uygulaması

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kahve Dükkanı',
      debugShowCheckedModeBanner: false,
      // Tema ayarları - kahverengi tonları kullandık
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6F4E37), // kahverengi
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
        scaffoldBackgroundColor: const Color(0xFFF5F0EB),
      ),
      // Ana sayfa olarak HomeScreen'i açıyoruz
      home: const HomeScreen(),
    );
  }
}

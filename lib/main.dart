import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

// 🚀 Keren banget! Kamu sudah berani mengimplementasikan Flutter UI untuk Mission 4 ini.
// 💡 Saran: Untuk mission ini, jangan lupakan juga simulasi print() di console ya!
void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    ),
  );
}
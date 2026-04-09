import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:mini_project/project.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Biar label debug di pojok kanan hilang
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // PERBAIKAN DI SINI:
      home: AnimatedSplashScreen(
        splash: Image.asset('assets/meong.jpg'), // Isi dengan widget Gambar
        nextScreen: const Project(),           // Halaman tujuan setelah splash
        splashIconSize: 250,                   // Atur ukuran gambar splash
        duration: 3000,                        // Durasi (3000ms = 3 detik)
        splashTransition: SplashTransition.fadeTransition, // Animasi munculnya
        backgroundColor: Colors.white,         // Warna latar belakang splash
      ),
    );
  }
}
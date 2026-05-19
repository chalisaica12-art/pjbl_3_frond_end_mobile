import 'package:flutter/material.dart';
import 'dart:async';

class Splash1 extends StatefulWidget {
  const Splash1({Key? key}) : super(key: key);

  @override
  State<Splash1> createState() => _Splash1State();
}

class _Splash1State extends State<Splash1> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _logoOpacityAnimation;

  @override
  void initState() {
    super.initState();

    // 1. Inisialisasi Controller
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    // 2. Inisialisasi Animasi (Harus sebelum build dijalankan)
    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 20.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.7, curve: Curves.easeInOut),
      ),
    );

    _logoOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
      ),
    );

    // 3. Jalankan Animasi
    _controller.forward();

    // 4. Navigasi ke Halaman Login setelah animasi selesai
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Timer(const Duration(milliseconds: 500), () {
          if (mounted) {
            // Pastikan menggunakan '/Login' (L Besar) sesuai main.dart
            Navigator.pushReplacementNamed(context, '/Login');
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: [
              // Background putih
              Container(color: Colors.white),
              
              // Titik merah yang membesar
              Center(
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: Color(0xFF73090D),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              
              // Logo yang muncul di akhir
              Center(
                child: Opacity(
                  opacity: _logoOpacityAnimation.value,
                  child: Image.asset(
                    'assets/gambar/logoawal.png', 
                    width: 350,
                    height: 350,
                    // Error handling jika gambar tidak ditemukan agar tidak crash
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.image_not_supported, size: 100, color: Colors.white);
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
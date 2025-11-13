import 'dart:async';
import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAppTitle;
  late Animation<double> _fadeName;
  late Animation<double> _fadeNim;

  final List<List<Color>> _gradients = [
    [const Color(0xff74ebd5), const Color(0xffACB6E5)],
    [const Color(0xff89f7fe), const Color(0xff66a6ff)],
    [const Color(0xffa1c4fd), const Color(0xffc2e9fb)],
  ];
  int _currentGradient = 0;

  @override
  void initState() {
    super.initState();

    // Controller untuk efek fade-in
    _fadeController =
        AnimationController(vsync: this, duration: const Duration(seconds: 3));

    _fadeAppTitle =
        _fadeController.drive(CurveTween(curve: const Interval(0.2, 0.5)));
    _fadeName =
        _fadeController.drive(CurveTween(curve: const Interval(0.4, 0.7)));
    _fadeNim =
        _fadeController.drive(CurveTween(curve: const Interval(0.6, 1.0)));

    _fadeController.forward();

    // Navigasi otomatis ke Dashboard
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    });

    // Ganti gradasi warna background setiap 2 detik
    Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() {
        _currentGradient = (_currentGradient + 1) % _gradients.length;
      });
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gradient = _gradients[_currentGradient];

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(seconds: 2),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Foto profil (tidak berputar)
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white70, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ],
                  image: const DecorationImage(
                    image: AssetImage('assets/images/profil.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Judul Aplikasi
              FadeTransition(
                opacity: _fadeAppTitle,
                child: const Text(
                  "OnlyHub",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Nama
              FadeTransition(
                opacity: _fadeName,
                child: const Text(
                  "Muhammad Anfasya Ramadan",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 5),

              // NIM
              FadeTransition(
                opacity: _fadeNim,
                child: const Text(
                  "152022248",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              const SizedBox(height: 40),
              const CircularProgressIndicator(
                color: Colors.white70,
                strokeWidth: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

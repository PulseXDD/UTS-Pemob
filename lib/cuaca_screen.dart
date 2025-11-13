// ------------------ Cuaca Screen (dinamis by suhu) ------------------
import 'dart:math';
import 'package:flutter/material.dart';

class CuacaScreen extends StatefulWidget {
  const CuacaScreen({super.key});

  @override
  State<CuacaScreen> createState() => _CuacaScreenState();
}

class _CuacaScreenState extends State<CuacaScreen> {
  final Map<String, Map<String, dynamic>> _dataCuaca = {
    'Bandung': {'suhu': 22, 'kondisi': 'Cerah', 'kelembapan': 75, 'angin': 10},
    'Jakarta': {'suhu': 33, 'kondisi': 'Berawan', 'kelembapan': 80, 'angin': 12},
    'Surabaya': {'suhu': 35, 'kondisi': 'Panas', 'kelembapan': 70, 'angin': 8},
    'Yogyakarta': {'suhu': 27, 'kondisi': 'Hujan', 'kelembapan': 85, 'angin': 9},
    'Medan': {'suhu': 30, 'kondisi': 'Cerah Berawan', 'kelembapan': 78, 'angin': 11},
  };

  String _selectedCity = 'Bandung';

  IconData _getWeatherIcon(String kondisi) {
    switch (kondisi.toLowerCase()) {
      case 'cerah':
        return Icons.wb_sunny;
      case 'berawan':
        return Icons.cloud;
      case 'cerah berawan':
        return Icons.wb_cloudy;
      case 'panas':
        return Icons.wb_incandescent;
      case 'hujan':
        return Icons.grain;
      default:
        return Icons.wb_cloudy_outlined;
    }
  }

  /// 🎨 Warna background dinamis berdasarkan suhu
  List<Color> _getGradientByTemperature(int suhu) {
    if (suhu <= 20) {
      // Dingin ❄️
      return [const Color(0xff83a4d4), const Color(0xffb6fbff)];
    } else if (suhu <= 29) {
      // Normal 🌤️
      return [const Color(0xff74ebd5), const Color(0xffACB6E5)];
    } else {
      // Panas ☀️
      return [const Color(0xffff9966), const Color(0xffff5e62)];
    }
  }

  void _refreshWeather() {
    final random = Random();
    setState(() {
      _dataCuaca[_selectedCity]!['suhu'] = 18 + random.nextInt(20); // antara 18–37°C
      _dataCuaca[_selectedCity]!['kelembapan'] = 60 + random.nextInt(30);
      _dataCuaca[_selectedCity]!['angin'] = 5 + random.nextInt(10);
    });
  }

  @override
  Widget build(BuildContext context) {
    final cuaca = _dataCuaca[_selectedCity]!;
    final suhu = cuaca['suhu'];
    final kondisi = cuaca['kondisi'];
    final kelembapan = cuaca['kelembapan'];
    final angin = cuaca['angin'];
    final warna = _getGradientByTemperature(suhu);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 700),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: warna,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Dropdown Pilih Kota
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: DropdownButton<String>(
                  value: _selectedCity,
                  dropdownColor: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  underline: const SizedBox(),
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                  items: _dataCuaca.keys
                      .map((city) => DropdownMenuItem<String>(
                            value: city,
                            child: Text(city,
                                style:
                                    const TextStyle(fontWeight: FontWeight.bold)),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCity = value!;
                    });
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Card Cuaca
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  children: [
                    Icon(_getWeatherIcon(kondisi), color: Colors.white, size: 80),
                    const SizedBox(height: 10),
                    Text(
                      "$suhu°C",
                      style: const TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      kondisi,
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _infoCuaca(Icons.water_drop, 'Kelembapan', '$kelembapan%'),
                        _infoCuaca(Icons.air, 'Angin', '$angin km/h'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Tombol Refresh
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.3),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                onPressed: _refreshWeather,
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text(
                  "Perbarui Cuaca",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCuaca(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 26),
        const SizedBox(height: 5),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 14)),
        Text(value,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

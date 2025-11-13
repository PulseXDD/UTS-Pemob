import 'package:flutter/material.dart';
import 'package:uts_pemob/detail_berita_screen.dart';

class BeritaScreen extends StatelessWidget {
  const BeritaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> beritaList = [
      {
        'judul': 'Teknologi AI Mengubah Dunia Pendidikan',
        'kategori': 'Teknologi',
        'tanggal': '12 Nov 2025',
        'ringkasan':
            'AI membantu guru memberikan pembelajaran personalisasi dan analisis performa siswa.',
        'gambar': 'assets/images/ai.jpg',
        'isi':
            'Dalam beberapa tahun terakhir, teknologi kecerdasan buatan (AI) telah digunakan dalam berbagai aspek pendidikan. AI membantu guru dalam memberikan pembelajaran personalisasi, memberikan analisis performa siswa, serta menciptakan materi belajar adaptif yang sesuai kebutuhan masing-masing siswa.'
      },
      {
        'judul': 'Inovasi Mobil Listrik Terbaru dari Indonesia',
        'kategori': 'Otomotif',
        'tanggal': '10 Nov 2025',
        'ringkasan':
            'Startup otomotif lokal meluncurkan mobil listrik dengan jangkauan hingga 500 km.',
        'gambar': 'assets/images/mobil_listrik.jpg',
        'isi':
            'Perusahaan otomotif asal Bandung baru saja memperkenalkan mobil listrik terbaru mereka dengan daya tempuh hingga 500 km per pengisian. Mobil ini mengusung desain aerodinamis dan baterai daur ulang yang ramah lingkungan.'
      },
      {
        'judul': 'Perkembangan Startup Digital di Asia Tenggara',
        'kategori': 'Ekonomi',
        'tanggal': '8 Nov 2025',
        'ringkasan':
            'Ekosistem startup di Asia Tenggara tumbuh pesat, menarik perhatian investor global.',
        'gambar': 'assets/images/startup.jpg',
        'isi':
            'Negara-negara seperti Indonesia, Singapura, dan Vietnam kini menjadi pusat inovasi digital. Banyak investor global tertarik menanamkan modal pada startup berbasis teknologi finansial dan e-commerce.'
      },
      {
        'judul': 'Cuaca Ekstrem Melanda Berbagai Wilayah',
        'kategori': 'Nasional',
        'tanggal': '6 Nov 2025',
        'ringkasan':
            'BMKG memperingatkan potensi hujan deras dan angin kencang di wilayah barat Indonesia.',
        'gambar': 'assets/images/cuaca.jpg',
        'isi':
            'Cuaca ekstrem diprediksi melanda beberapa wilayah di Indonesia bagian barat. Masyarakat diimbau untuk tetap waspada dan memantau informasi terbaru dari BMKG.'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent.shade100,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xffa1c4fd), Color(0xffc2e9fb)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: beritaList.length,
          itemBuilder: (context, index) {
            final berita = beritaList[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailBeritaScreen(data: berita),
                  ),
                );
              },
              child: Hero(
                tag: berita['judul']!,
                child: Card(
                  elevation: 6,
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      // Gambar berita
                      Image.asset(
                        berita['gambar']!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                      // Overlay gelap agar teks jelas
                      Container(
                        height: 180,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.6),
                              Colors.transparent
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),

                      // Informasi teks berita
                      Positioned(
                        bottom: 10,
                        left: 16,
                        right: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.blueAccent.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                berita['kategori']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              berita['judul']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              berita['tanggal']!,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
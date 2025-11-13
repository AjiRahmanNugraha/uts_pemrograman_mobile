import 'package:flutter/material.dart';

class BeritaPage extends StatelessWidget {
  const BeritaPage({super.key});

  // Data berita statis
  final List<Map<String, String>> beritaList = const [
    {
      'judul': 'Teknologi AI Meningkat Pesat di 2025',
      'deskripsi':
          'Kecerdasan buatan terus berkembang dan mulai diterapkan di berbagai bidang industri.',
      'gambar': 'assets/images/berita1.jpg',
    },
    {
      'judul': 'Flutter Jadi Framework Terpopuler',
      'deskripsi':
          'Flutter semakin populer di kalangan developer karena kemudahan dan performanya.',
      'gambar': 'assets/images/berita2.png',
    },
    {
      'judul': 'Keamanan Siber Jadi Prioritas Global',
      'deskripsi':
          'Organisasi dunia menyoroti pentingnya keamanan siber untuk melindungi data digital.',
      'gambar': 'assets/images/berita3.jpg',
    },
    {
      'judul': 'Robot Sepak Bola Buatan Mahasiswa Indonesia',
      'deskripsi':
          'Tim mahasiswa Indonesia sukses menciptakan robot sepak bola beroda untuk kompetisi nasional.',
      'gambar': 'assets/images/berita4.jpeg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Berita Terkini'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: beritaList.length,
        itemBuilder: (context, index) {
          final berita = beritaList[index];
          return Card(
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: Row(
              children: [
                // Gambar berita
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  child: Image.asset(
                    berita['gambar']!,
                    width: 120,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),

                // Teks berita
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          berita['judul']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          berita['deskripsi']!,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

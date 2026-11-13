import 'package:flutter/material.dart';

class KampusKu extends StatelessWidget {
  const KampusKu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // GAMBAR KAMPUS
              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Image.network(
                  'https://images.unsplash.com/photo-1562774053-701939374585?w=900',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(Icons.image, size: 60, color: Colors.grey),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              // NAMA KAMPUS
              const Text(
                'Universitas Multi Data Palembang',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),

              const Text(
                'Kota Palembang, Prov. Sumatera Selatan',
                style: TextStyle(fontSize: 13),
              ),

              const SizedBox(height: 12),

              // INFORMASI KAMPUS
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: infoKampus('Status', 'Aktif')),
                        Expanded(
                          child: infoKampus('Akreditasi', 'Baik Sekali'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                          child: infoKampus('Tanggal Berdiri', '9 April 2021'),
                        ),
                        Expanded(
                          child: infoKampus(
                            'Rasio Dosen : Mahasiswa',
                            '1:18.54',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // KONTAK KAMPUS
                    Row(
                      children: [
                        const Icon(Icons.phone, size: 15),
                        const SizedBox(width: 4),
                        const Expanded(
                          child: Text(
                            '0711-376400',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        const Icon(Icons.email, size: 15),
                        const SizedBox(width: 4),
                        const Expanded(
                          child: Text(
                            'kuliah@mdp.ac.id',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                        const Icon(Icons.language, size: 15),
                        const SizedBox(width: 4),
                        const Text('mdp.ac.id', style: TextStyle(fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ALAMAT DAN MAPS
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Alamat', style: TextStyle(fontSize: 13)),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Tombol Lihat Maps ditekan'),
                            ),
                          );
                        },
                        child: const Text('Lihat Maps'),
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
  }

  // WIDGET INFORMASI
  Widget infoKampus(String judul, String isi) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(judul, style: const TextStyle(fontSize: 12)),
        Text(
          isi,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

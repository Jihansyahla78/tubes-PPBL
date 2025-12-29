import 'package:flutter/material.dart';

import '../widgets/admin_drawer.dart';

class AdminTestimonialsPage extends StatelessWidget {
  const AdminTestimonialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data Dummy untuk Tampilan (Pengganti API)
    final List<Map<String, dynamic>> testimonials = [
      {
        'id': 1,
        'name': 'Wenny Puteri',
        'comment': 'UI di web ini perlu perbaikan sedikit agar lebih ramah pengguna.',
        'rating': 3,
        'status': 'Pending',
      },
      {
        'id': 2,
        'name': 'Nindy',
        'comment': 'Materinya sangat bagus dan mudah dipahami! Terima kasih.',
        'rating': 5,
        'status': 'Approved',
      },
      {
        'id': 3,
        'name': 'Fara',
        'comment': 'Respon admin cepat, tapi videonya kadang buffering.',
        'rating': 4,
        'status': 'Rejected',
      },
    ];

    return Scaffold(
      drawer: const AdminDrawer(),
      appBar: AppBar(
        title: const Text('Data Testimoni'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: testimonials.length,
        itemBuilder: (context, index) {
          final t = testimonials[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bagian Kiri: Konten Testimoni
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t['name'],
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text(t['comment']),
                        const SizedBox(height: 8),
                        // Menampilkan Bintang Rating
                        Row(
                          children: List.generate(
                            5,
                            (i) => Icon(
                              Icons.star,
                              size: 16,
                              color: i < t['rating'] ? Colors.amber : Colors.grey.shade300,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Badge Status
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: _getStatusColor(t['status']),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            "Status: ${t['status']}",
                            style: const TextStyle(color: Colors.white, fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Bagian Kanan: Tombol Aksi
                  Column(
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(80, 30),
                        ),
                        child: const Text("Setujui", style: TextStyle(fontSize: 12)),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          minimumSize: const Size(80, 30),
                        ),
                        child: const Text("Tolak", style: TextStyle(fontSize: 12)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Fungsi helper kecil untuk warna status
  Color _getStatusColor(String status) {
    switch (status) {
      case 'Approved': return Colors.green;
      case 'Rejected': return Colors.red;
      default: return Colors.orange;
    }
  }
}

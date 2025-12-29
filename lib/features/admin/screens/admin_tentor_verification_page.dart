import 'package:flutter/material.dart';

import '../widgets/admin_drawer.dart';

class AdminTentorPage extends StatelessWidget {
  const AdminTentorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AdminDrawer(),
      appBar: AppBar(
        title: const Text('Verifikasi Tentor'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Card Permohonan 1
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const CircleAvatar(child: Text("A")),
                  title: const Text("Agus Setiawan"),
                  subtitle: const Text("Matematika • Pengalaman 3 Tahun"),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    color: Colors.grey.shade100,
                    child: const Text("CV: Pernah mengajar di Bimbel X selama 2 tahun. Lulusan S1 Matematika UI."),
                  ),
                ),
                ButtonBar(
                  children: [
                    TextButton(onPressed: () {}, child: const Text("TOLAK", style: TextStyle(color: Colors.red))),
                    ElevatedButton(onPressed: () {}, child: const Text("SETUJUI")),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Card Permohonan 2
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const CircleAvatar(child: Text("R")),
                  title: const Text("Rina Wati"),
                  subtitle: const Text("Bahasa Inggris • Fresh Graduate"),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    color: Colors.grey.shade100,
                    child: const Text("CV: TOEFL Score 600. Aktif di organisasi kampus."),
                  ),
                ),
                ButtonBar(
                  children: [
                    TextButton(onPressed: () {}, child: const Text("TOLAK", style: TextStyle(color: Colors.red))),
                    ElevatedButton(onPressed: () {}, child: const Text("SETUJUI")),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

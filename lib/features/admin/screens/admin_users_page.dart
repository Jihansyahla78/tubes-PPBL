import 'package:flutter/material.dart';

import '../widgets/admin_drawer.dart';

class AdminUsersPage extends StatelessWidget {
  const AdminUsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AdminDrawer(),
      appBar: AppBar(
        title: const Text('Data Pengguna'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Daftar Semua User",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    // Layout Table (Pengganti List View Dinamis)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columns: const [
                          DataColumn(label: Text('No')),
                          DataColumn(label: Text('Nama')),
                          DataColumn(label: Text('Role')),
                          DataColumn(label: Text('Status')),
                          DataColumn(label: Text('Aksi')),
                        ],
                        rows: [
                          // Data Statis (Dummy) untuk Layout
                          _buildDataRow(1, "Naufal", "Siswa", true, context),
                          _buildDataRow(2, "Fara", "Tentor", true, context),
                          _buildDataRow(3, "Nindya", "Siswa", false, context),
                          _buildDataRow(4, "Budi", "Siswa", true, context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  DataRow _buildDataRow(int no, String name, String role, bool isActive, BuildContext context) {
    return DataRow(cells: [
      DataCell(Text(no.toString())),
      DataCell(Text(name)),
      DataCell(Text(role)),
      DataCell(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isActive ? Colors.green.shade100 : Colors.red.shade100,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            isActive ? 'Aktif' : 'Nonaktif',
            style: TextStyle(
              color: isActive ? Colors.green.shade800 : Colors.red.shade800,
              fontSize: 12
            ),
          ),
        )
      ),
      DataCell(
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: () {
                // Navigasi ke Detail (Contoh Layout Form)
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminUserDetailForm()));
              },
            ),
            // Tombol Hapus (Hanya UI, tanpa Dialog Alert Assesment 3)
            const IconButton(
              icon: Icon(Icons.delete, color: Colors.grey),
              onPressed: null, // Disabled untuk Assessment 2
            ),
          ],
        )
      ),
    ]);
  }
}


class AdminUserDetailForm extends StatelessWidget {
  const AdminUserDetailForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit User")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: "Nama Lengkap",
                border: OutlineInputBorder()
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder()
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Role",
                border: OutlineInputBorder()
              ),
              items: const [
                DropdownMenuItem(value: "Siswa", child: Text("Siswa")),
                DropdownMenuItem(value: "Tentor", child: Text("Tentor")),
              ], 
              onChanged: (val) {},
              value: "Siswa",
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Batal"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                    child: const Text("Simpan"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

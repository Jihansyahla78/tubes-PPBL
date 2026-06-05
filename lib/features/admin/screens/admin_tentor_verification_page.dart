import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../widgets/admin_drawer.dart';

class AdminTentorPage extends StatefulWidget {
  const AdminTentorPage({super.key});

  @override
  State<AdminTentorPage> createState() => _AdminTentorPageState();
}

class _AdminTentorPageState extends State<AdminTentorPage> {
  List<Map<String, dynamic>> tentors = [];

  @override
  void initState() {
    super.initState();
    loadTentors();
  }

  Future<void> loadTentors() async {
    tentors = await DatabaseHelper.instance.getTentors();
    setState(() {});
  }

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
  ElevatedButton.icon(
    onPressed: () async {
      await DatabaseHelper.instance.insertTentor({
        'nama': 'Tentor Baru',
        'bidang': 'Matematika',
        'status_verifikasi': 'Pending',
      });

      loadTentors();
    },
    icon: const Icon(Icons.add),
    label: const Text('Tambah Tentor'),
  ),

  const SizedBox(height: 16),

  ...tentors.map((tentor) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              child: Text(
                tentor['nama'][0],
              ),
            ),
            title: Text(tentor['nama']),
            subtitle: Text(tentor['bidang']),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              "Status : ${tentor['status_verifikasi']}",
            ),
          ),

          ButtonBar(
            children: [

              TextButton(
                onPressed: () async {
                  await DatabaseHelper.instance.updateTentor({
                    'id': tentor['id'],
                    'nama': tentor['nama'],
                    'bidang': tentor['bidang'],
                    'status_verifikasi': 'Ditolak',
                  });

                  loadTentors();
                },
                child: const Text(
                  "TOLAK",
                  style: TextStyle(color: Colors.red),
                ),
              ),

              ElevatedButton(
                onPressed: () async {
                  await DatabaseHelper.instance.updateTentor({
                    'id': tentor['id'],
                    'nama': tentor['nama'],
                    'bidang': tentor['bidang'],
                    'status_verifikasi': 'Disetujui',
                  });

                  loadTentors();
                },
                child: const Text("SETUJUI"),
              ),

              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () async {
                  await DatabaseHelper.instance.deleteTentor(
                    tentor['id'],
                  );

                  loadTentors();
                },
              ),

            ],
          ),
        ],
      ),
    );
  }).toList(),

],
      ),
    );
  }
}

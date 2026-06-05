import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../database/tentor_database.dart';
import '../services/tentor_preferences.dart';

class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> {
  List<Map<String, dynamic>> jadwal = [];
  final TextEditingController _hariController = TextEditingController();
  final TextEditingController _jamController = TextEditingController();
  final TextEditingController _mkController = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    TentorPreferences.setLastSection('Jadwal');
    _loadJadwal();
  }

  Future<void> _loadJadwal() async {
    final items = await TentorDatabase.instance.getJadwal();
    setState(() {
      jadwal = items;
      _isLoading = false;
    });
  }

  Future<void> _addJadwal() async {
    if (_hariController.text.isEmpty || _jamController.text.isEmpty || _mkController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon isi semua field")),
      );
      return;
    }

    await TentorDatabase.instance.insertJadwal({
      'hari': _hariController.text,
      'jam': _jamController.text,
      'matakuliah': _mkController.text,
    });
    _hariController.clear();
    _jamController.clear();
    _mkController.clear();
    Navigator.pop(context);
    await _loadJadwal();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Jadwal berhasil ditambahkan")),
    );
  }

  Future<void> _editJadwal(int index) async {
    final current = jadwal[index];
    final tempHariController = TextEditingController(text: current['hari']);
    final tempJamController = TextEditingController(text: current['jam']);
    final tempMkController = TextEditingController(text: current['matakuliah']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Jadwal"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tempHariController,
              decoration: const InputDecoration(
                labelText: "Hari",
                border: OutlineInputBorder(),
                hintText: "Contoh: Senin",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: tempJamController,
              decoration: const InputDecoration(
                labelText: "Jam",
                border: OutlineInputBorder(),
                hintText: "Contoh: 10:00 - 11:30",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: tempMkController,
              decoration: const InputDecoration(
                labelText: "Matakuliah",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (tempHariController.text.isNotEmpty && tempJamController.text.isNotEmpty && tempMkController.text.isNotEmpty) {
                await TentorDatabase.instance.updateJadwal({
                  'id': current['id'],
                  'hari': tempHariController.text,
                  'jam': tempJamController.text,
                  'matakuliah': tempMkController.text,
                });
                Navigator.pop(context);
                await _loadJadwal();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Jadwal berhasil diupdate")),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Semua field harus diisi")),
                );
              }
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteJadwal(int id) async {
    await TentorDatabase.instance.deleteJadwal(id);
    await _loadJadwal();
  }

  void _showAddDialog() {
    _hariController.clear();
    _jamController.clear();
    _mkController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tambah Jadwal"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _hariController,
              decoration: const InputDecoration(
                labelText: "Hari",
                border: OutlineInputBorder(),
                hintText: "Contoh: Senin",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _jamController,
              decoration: const InputDecoration(
                labelText: "Jam",
                border: OutlineInputBorder(),
                hintText: "Contoh: 10:00 - 11:30",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _mkController,
              decoration: const InputDecoration(
                labelText: "Matakuliah",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: _addJadwal,
            child: const Text("Tambah"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('Manajemen Jadwal', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : jadwal.isEmpty
              ? Center(
                  child: Text(
                    'Belum ada jadwal. Tambahkan sesi baru.',
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: jadwal.length,
                  itemBuilder: (context, index) {
                    final j = jadwal[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.teal,
                          child: Text(j['hari'][0], style: const TextStyle(color: Colors.white)),
                        ),
                        title: Text(j['hari'] ?? ''),
                        subtitle: Text('${j['jam']}\n${j['matakuliah'] ?? ''}'),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _editJadwal(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteJadwal(j['id'] as int),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _hariController.dispose();
    _jamController.dispose();
    _mkController.dispose();
    super.dispose();
  }
}

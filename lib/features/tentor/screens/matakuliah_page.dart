import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../database/tentor_database.dart';

class MatakuliahPage extends StatefulWidget {
  const MatakuliahPage({super.key});

  @override
  State<MatakuliahPage> createState() => _MatakuliahPageState();
}

class _MatakuliahPageState extends State<MatakuliahPage> {
  List<Map<String, dynamic>> matakuliah = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMatakuliah();
  }

  Future<void> _loadMatakuliah() async {
    final items = await TentorDatabase.instance.getMatakuliah();
    setState(() {
      matakuliah = items;
      _isLoading = false;
    });
  }

  Future<void> _addMatakuliah() async {
    if (_nameController.text.isEmpty || _codeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon isi semua field")),
      );
      return;
    }

    await TentorDatabase.instance.insertMatakuliah({
      'name': _nameController.text,
      'code': _codeController.text,
      'students': 0,
    });
    _nameController.clear();
    _codeController.clear();
    Navigator.pop(context);
    await _loadMatakuliah();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Matakuliah berhasil ditambahkan")),
    );
  }

  Future<void> _editMatakuliah(int index) async {
    final current = matakuliah[index];
    final tempNameController = TextEditingController(text: current['name']);
    final tempCodeController = TextEditingController(text: current['code']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Matakuliah"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tempNameController,
              decoration: const InputDecoration(
                labelText: "Nama Matakuliah",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: tempCodeController,
              decoration: const InputDecoration(
                labelText: "Kode Matakuliah",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (tempNameController.text.isNotEmpty && tempCodeController.text.isNotEmpty) {
                await TentorDatabase.instance.updateMatakuliah({
                  'id': current['id'],
                  'name': tempNameController.text,
                  'code': tempCodeController.text,
                  'students': current['students'],
                });
                Navigator.pop(context);
                await _loadMatakuliah();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Matakuliah berhasil diupdate")),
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

  Future<void> _deleteMatakuliah(int id) async {
    await TentorDatabase.instance.deleteMatakuliah(id);
    await _loadMatakuliah();
  }

  void _showAddDialog() {
    _nameController.clear();
    _codeController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tambah Matakuliah"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Nama Matakuliah",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _codeController,
              decoration: const InputDecoration(
                labelText: "Kode Matakuliah",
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
            onPressed: _addMatakuliah,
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
        backgroundColor: Colors.purple,
        title: Text('Manajemen Matakuliah', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : matakuliah.isEmpty
              ? Center(
                  child: Text(
                    'Belum ada matakuliah. Tambahkan data baru.',
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: matakuliah.length,
                  itemBuilder: (context, index) {
                    final mk = matakuliah[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.purple,
                          child: Text(mk['code'][0], style: const TextStyle(color: Colors.white)),
                        ),
                        title: Text(mk['name'] ?? ''),
                        subtitle: Text('${mk['code']} • ${mk['students']} siswa'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _editMatakuliah(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteMatakuliah(mk['id'] as int),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    super.dispose();
  }
}

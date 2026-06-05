import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../database/tentor_database.dart';

class ModulPage extends StatefulWidget {
  const ModulPage({super.key});

  @override
  State<ModulPage> createState() => _ModulPageState();
}

class _ModulPageState extends State<ModulPage> {
  List<Map<String, dynamic>> modul = [];
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _mkController = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadModul();
  }

  Future<void> _loadModul() async {
    final items = await TentorDatabase.instance.getModul();
    setState(() {
      modul = items;
      _isLoading = false;
    });
  }

  Future<void> _addModul() async {
    if (_titleController.text.isEmpty || _mkController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon isi semua field")),
      );
      return;
    }

    await TentorDatabase.instance.insertModul({
      'title': _titleController.text,
      'matakuliah': _mkController.text,
      'lessons': 0,
    });
    _titleController.clear();
    _mkController.clear();
    Navigator.pop(context);
    await _loadModul();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Modul berhasil ditambahkan")),
    );
  }

  Future<void> _editModul(int index) async {
    final current = modul[index];
    final tempTitleController = TextEditingController(text: current['title']);
    final tempMkController = TextEditingController(text: current['matakuliah']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Modul"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tempTitleController,
              decoration: const InputDecoration(
                labelText: "Judul Modul",
                border: OutlineInputBorder(),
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
              if (tempTitleController.text.isNotEmpty && tempMkController.text.isNotEmpty) {
                await TentorDatabase.instance.updateModul({
                  'id': current['id'],
                  'title': tempTitleController.text,
                  'matakuliah': tempMkController.text,
                  'lessons': current['lessons'],
                });
                Navigator.pop(context);
                await _loadModul();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Modul berhasil diupdate")),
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

  Future<void> _deleteModul(int id) async {
    await TentorDatabase.instance.deleteModul(id);
    await _loadModul();
  }

  void _showAddDialog() {
    _titleController.clear();
    _mkController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tambah Modul"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: "Judul Modul",
                border: OutlineInputBorder(),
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
            onPressed: _addModul,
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
        backgroundColor: Colors.deepOrange,
        title: Text('Manajemen Modul', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : modul.isEmpty
              ? Center(
                  child: Text(
                    'Belum ada modul. Tambahkan data baru.',
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: modul.length,
                  itemBuilder: (context, index) {
                    final m = modul[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.deepOrange,
                          child: Text(m['title'][0], style: const TextStyle(color: Colors.white)),
                        ),
                        title: Text(m['title'] ?? ''),
                        subtitle: Text('${m['matakuliah']} • ${m['lessons']} pelajaran'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _editModul(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteModul(m['id'] as int),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _mkController.dispose();
    super.dispose();
  }
}

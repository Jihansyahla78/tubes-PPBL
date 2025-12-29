import 'package:flutter/material.dart';


class ModulPage extends StatefulWidget {
  const ModulPage({super.key});

  @override
  State<ModulPage> createState() => _ModulPageState();
}

class _ModulPageState extends State<ModulPage> {
  List<Map<String, String>> modul = [
    {'title': 'BAB 1: Pengenalan', 'matakuliah': 'Matematika Dasar', 'lessons': '5'},
    {'title': 'BAB 2: Operasi Dasar', 'matakuliah': 'Matematika Dasar', 'lessons': '8'},
  ];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _mkController = TextEditingController();

  void _addModul() {
    if (_titleController.text.isEmpty || _mkController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon isi semua field")),
      );
      return;
    }

    setState(() {
      modul.add({
        'title': _titleController.text,
        'matakuliah': _mkController.text,
        'lessons': '0',
      });
    });

    _titleController.clear();
    _mkController.clear();
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Modul berhasil ditambahkan")),
    );
  }

  void _editModul(int index) {
    TextEditingController tempTitleController = TextEditingController(text: modul[index]['title']);
    TextEditingController tempMkController = TextEditingController(text: modul[index]['matakuliah']);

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
            onPressed: () {
              tempTitleController.dispose();
              tempMkController.dispose();
              Navigator.pop(context);
            },
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (tempTitleController.text.isNotEmpty && tempMkController.text.isNotEmpty) {
                setState(() {
                  modul[index] = {
                    'title': tempTitleController.text,
                    'matakuliah': tempMkController.text,
                    'lessons': modul[index]['lessons']!,
                  };
                });
                tempTitleController.dispose();
                tempMkController.dispose();
                Navigator.pop(context);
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

  void _showAddDialog() {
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
        title: const Text("Manajemen Modul"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: modul.length,
        itemBuilder: (context, index) {
          final m = modul[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.note),
              ),
              title: Text(m['title']!),
              subtitle: Text("${m['matakuliah']!} • ${m['lessons']} Pelajaran"),
              trailing: SizedBox(
                width: 120,
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _editModul(index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          modul.removeAt(index);
                        });
                      },
                    ),
                  ],
                ),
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

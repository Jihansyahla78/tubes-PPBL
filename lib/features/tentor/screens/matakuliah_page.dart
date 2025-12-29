import 'package:flutter/material.dart';


class MatakuliahPage extends StatefulWidget {
  const MatakuliahPage({super.key});

  @override
  State<MatakuliahPage> createState() => _MatakuliahPageState();
}

class _MatakuliahPageState extends State<MatakuliahPage> {
  List<Map<String, String>> matakuliah = [
    {'name': 'Matematika Dasar', 'code': 'MTK101', 'students': '12'},
    {'name': 'Bahasa Indonesia', 'code': 'BIN201', 'students': '18'},
  ];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  void _addMatakuliah() {
    if (_nameController.text.isEmpty || _codeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon isi semua field")),
      );
      return;
    }

    setState(() {
      matakuliah.add({
        'name': _nameController.text,
        'code': _codeController.text,
        'students': '0',
      });
    });

    _nameController.clear();
    _codeController.clear();
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Matakuliah berhasil ditambahkan")),
    );
  }

  void _editMatakuliah(int index) {
    TextEditingController tempNameController = TextEditingController(text: matakuliah[index]['name']);
    TextEditingController tempCodeController = TextEditingController(text: matakuliah[index]['code']);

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
              tempNameController.dispose();
              tempCodeController.dispose();
              Navigator.pop(context);
            },
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (tempNameController.text.isNotEmpty && tempCodeController.text.isNotEmpty) {
                setState(() {
                  matakuliah[index] = {
                    'name': tempNameController.text,
                    'code': tempCodeController.text,
                    'students': matakuliah[index]['students']!,
                  };
                });
                tempNameController.dispose();
                tempCodeController.dispose();
                Navigator.pop(context);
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

  void _showAddDialog() {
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
        title: const Text("Manajemen Matakuliah"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: matakuliah.length,
        itemBuilder: (context, index) {
          final mk = matakuliah[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.book),
              ),
              title: Text(mk['name']!),
              subtitle: Text("${mk['code']!} • ${mk['students']} Siswa"),
              trailing: SizedBox(
                width: 120,
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _editMatakuliah(index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          matakuliah.removeAt(index);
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

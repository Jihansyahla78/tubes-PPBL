import 'package:flutter/material.dart';


class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> {
  List<Map<String, String>> jadwal = [
    {'hari': 'Senin', 'jam': '10:00 - 11:30', 'matakuliah': 'Matematika Dasar'},
    {'hari': 'Rabu', 'jam': '13:00 - 14:30', 'matakuliah': 'Bahasa Indonesia'},
    {'hari': 'Jumat', 'jam': '15:00 - 16:30', 'matakuliah': 'Matematika Dasar'},
  ];

  final TextEditingController _hariController = TextEditingController();
  final TextEditingController _jamController = TextEditingController();
  final TextEditingController _mkController = TextEditingController();

  void _addJadwal() {
    if (_hariController.text.isEmpty || _jamController.text.isEmpty || _mkController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon isi semua field")),
      );
      return;
    }

    setState(() {
      jadwal.add({
        'hari': _hariController.text,
        'jam': _jamController.text,
        'matakuliah': _mkController.text,
      });
    });

    _hariController.clear();
    _jamController.clear();
    _mkController.clear();
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Jadwal berhasil ditambahkan")),
    );
  }

  void _editJadwal(int index) {
    TextEditingController tempHariController = TextEditingController(text: jadwal[index]['hari']);
    TextEditingController tempJamController = TextEditingController(text: jadwal[index]['jam']);
    TextEditingController tempMkController = TextEditingController(text: jadwal[index]['matakuliah']);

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
            onPressed: () {
              tempHariController.dispose();
              tempJamController.dispose();
              tempMkController.dispose();
              Navigator.pop(context);
            },
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (tempHariController.text.isNotEmpty && tempJamController.text.isNotEmpty && tempMkController.text.isNotEmpty) {
                setState(() {
                  jadwal[index] = {
                    'hari': tempHariController.text,
                    'jam': tempJamController.text,
                    'matakuliah': tempMkController.text,
                  };
                });
                tempHariController.dispose();
                tempJamController.dispose();
                tempMkController.dispose();
                Navigator.pop(context);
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

  void _showAddDialog() {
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
        title: const Text("Manajemen Jadwal"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: jadwal.length,
        itemBuilder: (context, index) {
          final j = jadwal[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.schedule),
              ),
              title: Text(j['hari']!),
              subtitle: Text("${j['jam']!}\n${j['matakuliah']!}"),
              isThreeLine: true,
              trailing: SizedBox(
                width: 120,
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _editJadwal(index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          jadwal.removeAt(index);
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

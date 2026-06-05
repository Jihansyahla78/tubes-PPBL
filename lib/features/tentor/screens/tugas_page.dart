import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../database/tentor_database.dart';
import '../services/tentor_preferences.dart';

class TugasPage extends StatefulWidget {
  const TugasPage({super.key});

  @override
  State<TugasPage> createState() => _TugasPageState();
}

class _TugasPageState extends State<TugasPage> {
  List<Map<String, dynamic>> tugas = [];
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _deadlineController = TextEditingController();
  final TextEditingController _mkController = TextEditingController();
  String _selectedStatus = 'Pending';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    TentorPreferences.setLastSection('Tugas');
    _loadTugas();
  }

  Future<void> _loadTugas() async {
    final items = await TentorDatabase.instance.getTugas();
    setState(() {
      tugas = items;
      _isLoading = false;
    });
  }

  Future<void> _addTugas() async {
    if (_titleController.text.isEmpty || _deadlineController.text.isEmpty || _mkController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mohon isi semua field')));
      return;
    }

    await TentorDatabase.instance.insertTugas({
      'title': _titleController.text,
      'deadline': _deadlineController.text,
      'matakuliah': _mkController.text,
      'status': _selectedStatus,
    });
    Navigator.pop(context);
    await _loadTugas();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tugas berhasil ditambahkan')));
  }

  Future<void> _updateTugas(int index) async {
    final current = tugas[index];
    final tempTitleController = TextEditingController(text: current['title']);
    final tempDeadlineController = TextEditingController(text: current['deadline']);
    final tempMkController = TextEditingController(text: current['matakuliah']);
    String tempStatus = current['status'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Tugas'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tempTitleController,
              decoration: const InputDecoration(labelText: 'Judul Tugas', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: tempDeadlineController,
              decoration: const InputDecoration(labelText: 'Deadline', border: OutlineInputBorder(), hintText: 'YYYY-MM-DD'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: tempMkController,
              decoration: const InputDecoration(labelText: 'Matakuliah', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: tempStatus,
              decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
              items: ['Pending', 'Selesai'].map((status) => DropdownMenuItem(value: status, child: Text(status))).toList(),
              onChanged: (value) {
                tempStatus = value ?? tempStatus;
              },
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () async {
              if (tempTitleController.text.isEmpty || tempDeadlineController.text.isEmpty || tempMkController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mohon isi semua field')));
                return;
              }
              await TentorDatabase.instance.updateTugas({
                'id': current['id'],
                'title': tempTitleController.text,
                'deadline': tempDeadlineController.text,
                'matakuliah': tempMkController.text,
                'status': tempStatus,
              });
              Navigator.pop(context);
              await _loadTugas();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tugas berhasil diupdate')));
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteTugas(int id) async {
    await TentorDatabase.instance.deleteTugas(id);
    await _loadTugas();
  }

  void _showAddDialog() {
    _titleController.clear();
    _deadlineController.clear();
    _mkController.clear();
    _selectedStatus = 'Pending';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Tugas'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Judul Tugas', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _deadlineController,
              decoration: const InputDecoration(labelText: 'Deadline', border: OutlineInputBorder(), hintText: 'YYYY-MM-DD'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _mkController,
              decoration: const InputDecoration(labelText: 'Matakuliah', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedStatus,
              decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
              items: ['Pending', 'Selesai'].map((status) => DropdownMenuItem(value: status, child: Text(status))).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedStatus = value ?? _selectedStatus;
                });
              },
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(onPressed: _addTugas, child: const Text('Tambah')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text('Manajemen Tugas', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : tugas.isEmpty
              ? Center(child: Text('Belum ada tugas. Tambahkan tugas baru.', style: GoogleFonts.poppins(fontSize: 16)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: tugas.length,
                  itemBuilder: (context, index) {
                    final item = tugas[index];
                    return Card(
                      child: ListTile(
                        title: Text(item['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${item['matakuliah']} • Deadline: ${item['deadline']}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => _updateTugas(index)),
                            IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _deleteTugas(item['id'] as int)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _deadlineController.dispose();
    _mkController.dispose();
    super.dispose();
  }
}

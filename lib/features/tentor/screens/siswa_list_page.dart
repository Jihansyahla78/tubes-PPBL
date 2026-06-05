import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../database/tentor_database.dart';
import '../services/tentor_preferences.dart';

class SiswaPage extends StatefulWidget {
  const SiswaPage({super.key});

  @override
  State<SiswaPage> createState() => _SiswaPageState();
}

class _SiswaPageState extends State<SiswaPage> {
  List<Map<String, dynamic>> siswa = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _mkController = TextEditingController();
  String _selectedStatus = 'Aktif';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    TentorPreferences.setLastSection('Siswa');
    _loadSiswa();
  }

  Future<void> _loadSiswa() async {
    final items = await TentorDatabase.instance.getSiswa();
    setState(() {
      siswa = items;
      _isLoading = false;
    });
  }

  Future<void> _addSiswa() async {
    if (_nameController.text.isEmpty || _nimController.text.isEmpty || _mkController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field harus diisi')),
      );
      return;
    }

    await TentorDatabase.instance.insertSiswa({
      'name': _nameController.text,
      'nim': _nimController.text,
      'status': _selectedStatus,
      'matakuliah': _mkController.text,
    });
    await _loadSiswa();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Siswa berhasil ditambahkan')),
    );
  }

  Future<void> _updateSiswa(int id, Map<String, dynamic> data) async {
    await TentorDatabase.instance.updateSiswa({
      'id': id,
      'name': data['name'],
      'nim': data['nim'],
      'status': data['status'],
      'matakuliah': data['matakuliah'],
    });
    await _loadSiswa();
  }

  Future<void> _deleteSiswa(int id) async {
    await TentorDatabase.instance.deleteSiswa(id);
    await _loadSiswa();
  }

  void _showAddSiswaDialog() {
    _nameController.clear();
    _nimController.clear();
    _mkController.clear();
    _selectedStatus = 'Aktif';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Tambah Siswa Baru'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Siswa',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _nimController,
                  decoration: const InputDecoration(
                    labelText: 'NIM',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge),
                    hintText: 'Contoh: 2024001',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _mkController,
                  decoration: const InputDecoration(
                    labelText: 'Matakuliah',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.book),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.check_circle),
                  ),
                  items: ['Aktif', 'Nonaktif'].map((status) => DropdownMenuItem(value: status, child: Text(status))).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedStatus = value!;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                await _addSiswa();
                Navigator.pop(context);
              },
              child: const Text('Tambah'),
            ),
          ],
        ),
      ),
    );
  }

  void _showSiswaDetail(BuildContext context, Map<String, dynamic> siswaData, int index) {
    showModalBottomSheet(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Detail Siswa',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.indigo,
                      child: Text(
                        siswaData['name'][0].toUpperCase(),
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(siswaData['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('NIM: ${siswaData['nim']}'),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildDetailRow('Matakuliah', siswaData['matakuliah']),
                _buildDetailRow('Status', siswaData['status']),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.edit),
                        label: const Text('Edit'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                        onPressed: () {
                          Navigator.pop(context);
                          _showEditSiswaDialog(index);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.delete),
                        label: const Text('Hapus'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                        onPressed: () async {
                          await _deleteSiswa(siswaData['id'] as int);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Siswa berhasil dihapus')),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEditSiswaDialog(int index) {
    final tempNameController = TextEditingController(text: siswa[index]['name']);
    final tempNimController = TextEditingController(text: siswa[index]['nim']);
    final tempMkController = TextEditingController(text: siswa[index]['matakuliah']);
    String tempStatus = siswa[index]['status'];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Edit Siswa'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tempNameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Siswa',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: tempNimController,
                  decoration: const InputDecoration(
                    labelText: 'NIM',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: tempMkController,
                  decoration: const InputDecoration(
                    labelText: 'Matakuliah',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.book),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: tempStatus,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.check_circle),
                  ),
                  items: ['Aktif', 'Nonaktif'].map((status) => DropdownMenuItem(value: status, child: Text(status))).toList(),
                  onChanged: (value) {
                    setState(() {
                      tempStatus = value!;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (tempNameController.text.isNotEmpty && tempNimController.text.isNotEmpty && tempMkController.text.isNotEmpty) {
                  await _updateSiswa(siswa[index]['id'] as int, {
                    'name': tempNameController.text,
                    'nim': tempNimController.text,
                    'status': tempStatus,
                    'matakuliah': tempMkController.text,
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Siswa berhasil diperbarui')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Semua field harus diisi')),
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text('Daftar Siswa', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${siswa.length} Siswa',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : siswa.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.people_outline, size: 80, color: Colors.grey[300]),
                      const SizedBox(height: 16),
                      Text('Belum ada siswa', style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[600])),
                      const SizedBox(height: 8),
                      Text('Tambahkan siswa baru dengan tombol +', style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500])),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: siswa.length,
                  itemBuilder: (context, index) {
                    final s = siswa[index];
                    return GestureDetector(
                      onTap: () => _showSiswaDetail(context, s, index),
                      child: Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.indigo,
                            child: Text(s['name'][0].toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                          title: Text(s['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('${s['nim']} • ${s['matakuliah']}'),
                          trailing: Chip(
                            label: Text(s['status']),
                            backgroundColor: s['status'] == 'Aktif' ? Colors.green : Colors.orange,
                            labelStyle: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddSiswaDialog,
        backgroundColor: Colors.indigo,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Siswa'),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _mkController.dispose();
    super.dispose();
  }
}

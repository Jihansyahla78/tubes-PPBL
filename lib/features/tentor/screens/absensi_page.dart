import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../database/tentor_database.dart';
import '../services/tentor_preferences.dart';

class AbsensiPage extends StatefulWidget {
  const AbsensiPage({super.key});

  @override
  State<AbsensiPage> createState() => _AbsensiPageState();
}

class _AbsensiPageState extends State<AbsensiPage> {
  List<Map<String, dynamic>> absensi = [];
  List<Map<String, dynamic>> siswa = [];
  bool _isLoading = true;
  final TextEditingController _dateController = TextEditingController();
  int? _selectedSiswaId;
  String _selectedStatus = 'Hadir';

  @override
  void initState() {
    super.initState();
    TentorPreferences.setLastSection('Absensi');
    _loadData();
  }

  Future<void> _loadData() async {
    final siswaList = await TentorDatabase.instance.getSiswa();
    final absensiList = await TentorDatabase.instance.getAbsensi();

    setState(() {
      siswa = siswaList;
      absensi = absensiList;
      _selectedSiswaId = siswa.isNotEmpty ? siswa.first['id'] as int : null;
      _isLoading = false;
    });
  }

  Future<void> _addAbsensi() async {
    if (_dateController.text.isEmpty || _selectedSiswaId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Isi tanggal dan siswa terlebih dahulu')));
      return;
    }

    await TentorDatabase.instance.insertAbsensi({
      'date': _dateController.text,
      'status': _selectedStatus,
      'siswa_id': _selectedSiswaId,
    });
    Navigator.pop(context);
    await _loadData();
  }

  Future<void> _deleteAbsensi(int id) async {
    await TentorDatabase.instance.deleteAbsensi(id);
    await _loadData();
  }

  void _showAddDialog() {
    _dateController.clear();
    _selectedStatus = 'Hadir';
    _selectedSiswaId = siswa.isNotEmpty ? siswa.first['id'] as int : null;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Absensi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _dateController,
              decoration: const InputDecoration(labelText: 'Tanggal', border: OutlineInputBorder(), hintText: 'YYYY-MM-DD'),
            ),
            const SizedBox(height: 12),
            if (siswa.isNotEmpty)
              DropdownButtonFormField<int>(
                value: _selectedSiswaId,
                decoration: const InputDecoration(labelText: 'Siswa', border: OutlineInputBorder()),
                items: siswa
                    .map((item) => DropdownMenuItem(
                          value: item['id'] as int,
                          child: Text(item['name'] ?? 'Siswa ${item['id']}'),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedSiswaId = value;
                  });
                },
              )
            else
              const Text('Belum ada siswa yang terdaftar.'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedStatus,
              decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
              items: ['Hadir', 'Tidak Hadir'].map((status) => DropdownMenuItem(value: status, child: Text(status))).toList(),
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
          ElevatedButton(onPressed: _addAbsensi, child: const Text('Simpan')),
        ],
      ),
    );
  }

  String _studentName(int siswaId) {
    final student = siswa.firstWhere(
      (element) => element['id'] == siswaId,
      orElse: () => {},
    );
    return student.isNotEmpty ? student['name'] as String : 'Siswa #$siswaId';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('Absensi Siswa', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : absensi.isEmpty
              ? Center(child: Text('Belum ada catatan absensi.', style: GoogleFonts.poppins(fontSize: 16)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: absensi.length,
                  itemBuilder: (context, index) {
                    final item = absensi[index];
                    final siswaId = item['siswa_id'] as int?;
                    final studentName = siswaId != null ? _studentName(siswaId) : 'Tidak ditentukan';
                    return Card(
                      child: ListTile(
                        title: Text(studentName, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${item['date']} • ${item['status']}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteAbsensi(item['id'] as int),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }
}

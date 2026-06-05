import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../widgets/admin_drawer.dart';

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  List<Map<String, dynamic>> users = [];

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {
    users = await DatabaseHelper.instance.getUsers();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AdminDrawer(),
      appBar: AppBar(
        title: const Text('Data Pengguna'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Daftar Semua User",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                ElevatedButton.icon(
                  onPressed: () async {
                    await DatabaseHelper.instance.insertUser({
                      'nama': 'User Baru',
                      'role': 'Siswa',
                      'aktif': 1,
                    });

                    loadUsers();
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah User'),
                ),

                const SizedBox(height: 10),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('No')),
                      DataColumn(label: Text('Nama')),
                      DataColumn(label: Text('Role')),
                      DataColumn(label: Text('Status')),
                      DataColumn(label: Text('Aksi')),
                    ],
                    rows: users.map((user) {
                      return DataRow(cells: [
                        DataCell(Text(user['id'].toString())),
                        DataCell(Text(user['nama'])),
                        DataCell(Text(user['role'])),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: user['aktif'] == 1
                                  ? Colors.green.shade100
                                  : Colors.red.shade100,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              user['aktif'] == 1 ? 'Aktif' : 'Nonaktif',
                              style: TextStyle(
                                color: user['aktif'] == 1
                                    ? Colors.green.shade800
                                    : Colors.red.shade800,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),

                        // ACTION BUTTONS
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit,
                                    color: Colors.blue),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          AdminUserDetailForm(user: user),
                                    ),
                                  ).then((_) => loadUsers());
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.red),
                                onPressed: () async {
                                  await DatabaseHelper.instance
                                      .deleteUser(user['id']);
                                  loadUsers();
                                },
                              ),
                            ],
                          ),
                        ),
                      ]);
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



//# ✏️ EDIT PAGE (UPDATE SQLITE BENERAN)


class AdminUserDetailForm extends StatefulWidget {
  final Map<String, dynamic> user;

  const AdminUserDetailForm({super.key, required this.user});

  @override
  State<AdminUserDetailForm> createState() =>
      _AdminUserDetailFormState();
}

class _AdminUserDetailFormState extends State<AdminUserDetailForm> {
  late TextEditingController namaC;
  late String role;

  @override
  void initState() {
    super.initState();
    namaC = TextEditingController(text: widget.user['nama']);
    role = widget.user['role'];
  }

  @override
  void dispose() {
    namaC.dispose();
    super.dispose();
  }

  Future<void> updateData() async {
    await DatabaseHelper.instance.updateUser({
      'id': widget.user['id'],
      'nama': namaC.text,
      'role': role,
      'aktif': widget.user['aktif'],
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit User"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: namaC,
              decoration: const InputDecoration(
                labelText: "Nama Lengkap",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: role,
              items: const [
                DropdownMenuItem(value: "Siswa", child: Text("Siswa")),
                DropdownMenuItem(value: "Tentor", child: Text("Tentor")),
              ],
              onChanged: (val) {
                setState(() {
                  role = val!;
                });
              },
              decoration: const InputDecoration(
                labelText: "Role",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Batal"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      await updateData();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Simpan"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}